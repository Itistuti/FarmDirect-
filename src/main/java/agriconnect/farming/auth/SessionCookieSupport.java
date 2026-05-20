package agriconnect.farming.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public final class SessionCookieSupport {
    private static final String SESSION_COOKIE_NAME = "JSESSIONID";
    private static final String SAME_SITE_POLICY = "Lax";

    private SessionCookieSupport() {
    }

    public static void attachSessionCookie(HttpServletRequest request, HttpServletResponse response, String sessionId) {
        if (sessionId == null || sessionId.isBlank()) {
            return;
        }
        response.addHeader("Set-Cookie", buildCookie(request, sessionId, false));
    }

    public static void expireSessionCookie(HttpServletRequest request, HttpServletResponse response) {
        response.addHeader("Set-Cookie", buildCookie(request, "", true));
    }

    private static String buildCookie(HttpServletRequest request, String value, boolean expireNow) {
        StringBuilder builder = new StringBuilder(128);
        builder.append(SESSION_COOKIE_NAME).append("=").append(value).append("; Path=");
        String path = request.getContextPath();
        if (path == null || path.isBlank()) {
            builder.append("/");
        } else {
            builder.append(path);
        }
        if (expireNow) {
            builder.append("; Max-Age=0");
        }
        builder.append("; HttpOnly; SameSite=").append(SAME_SITE_POLICY);
        if (request.isSecure()) {
            builder.append("; Secure");
        }
        return builder.toString();
    }
}
