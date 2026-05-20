package agriconnect.farming.auth;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebFilter(filterName = "authFilter", urlPatterns = {
        "/customer-dashboard.jsp",
        "/farmer-dashboard.jsp",
        "/api/customer/*",
        "/api/farmer/*",
        "/api/protected/*"
})
public class AuthFilter implements Filter {
    private final AuthService authService = AuthService.getInstance();

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        String path = normalizedPath(request);
        boolean isApiRequest = path.startsWith("/api/");

        HttpSession session = request.getSession(false);
        if (session == null) {
            handleUnauthenticated(request, response, isApiRequest, "Please log in first");
            return;
        }

        Object email = session.getAttribute(SessionKeys.USER_EMAIL);
        if (!(email instanceof String)) {
            session.invalidate();
            handleUnauthenticated(request, response, isApiRequest, "Please log in again");
            return;
        }

        User user = authService.findByEmail((String) email);
        if (user == null) {
            session.invalidate();
            handleUnauthenticated(request, response, isApiRequest, "Please log in again");
            return;
        }

        Role requiredRole = requiredRoleForPath(path);
        if (requiredRole != null && user.getRole() != requiredRole) {
            handleForbidden(request, response, isApiRequest);
            return;
        }

        SessionCookieSupport.attachSessionCookie(request, response, session.getId());
        chain.doFilter(req, res);
    }

    private void handleUnauthenticated(HttpServletRequest request, HttpServletResponse response, boolean isApiRequest, String message) throws IOException {
        if (isApiRequest) {
            response.setContentType("application/json;charset=UTF-8");
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write(JsonSupport.errorJson(message));
            return;
        }

        String encoded = URLEncoder.encode(message, StandardCharsets.UTF_8);
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=" + encoded);
    }

    private void handleForbidden(HttpServletRequest request, HttpServletResponse response, boolean isApiRequest) throws IOException {
        if (isApiRequest) {
            response.setContentType("application/json;charset=UTF-8");
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            response.getWriter().write(JsonSupport.errorJson("You do not have permission to access this resource"));
            return;
        }

        String encoded = URLEncoder.encode("You do not have permission to access this page", StandardCharsets.UTF_8);
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=" + encoded);
    }

    private Role requiredRoleForPath(String path) {
        if (path.startsWith("/api/customer/") || "/customer-dashboard.jsp".equals(path)) {
            return Role.CUSTOMER;
        }
        if (path.startsWith("/api/farmer/") || "/farmer-dashboard.jsp".equals(path)) {
            return Role.FARMER;
        }
        return null;
    }

    private String normalizedPath(HttpServletRequest request) {
        String uri = request.getRequestURI();
        String context = request.getContextPath();
        if (context != null && !context.isEmpty() && uri.startsWith(context)) {
            return uri.substring(context.length());
        }
        return uri;
    }
}
