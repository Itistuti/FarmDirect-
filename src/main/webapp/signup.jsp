<%@ page import="agriconnect.farming.auth.AuthService" %>
<%@ page import="agriconnect.farming.auth.SessionKeys" %>
<%
    Object role = session.getAttribute(SessionKeys.USER_ROLE);
    Object email = session.getAttribute(SessionKeys.USER_EMAIL);
    if (email instanceof String && !((String) email).isBlank()) {
        if (AuthService.getInstance().findByEmail((String) email) == null) {
            session.invalidate();
            role = null;
            email = null;
        }
    }
    boolean forceView = "true".equalsIgnoreCase(request.getParameter("force"));
    if (!forceView && role != null && email instanceof String && !((String) email).isBlank()) {
        String target = "FARMER".equalsIgnoreCase(role.toString())
                ? "/farmer-dashboard.jsp"
                : "/customer-dashboard.jsp";
        response.sendRedirect(request.getContextPath() + target);
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign up - FarmDirect</title>
    <base href="${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="assets/styles.css">
    <script src="assets/auth.js" defer></script>
    <style>
        .modal-popup {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            border-radius: 12px;
            padding: 32px 28px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            z-index: 2000;
            max-width: 480px;
            width: 90%;
            animation: slideIn 0.3s ease-out;
            border: 1px solid var(--color-border);
        }
        .modal-popup.success {
            border-top: 4px solid #2F513E;
        }
        .modal-popup.error {
            border-top: 4px solid #8C3F2A;
        }
        .modal-popup h2 {
            margin-top: 0;
            margin-bottom: 12px;
            font-size: 24px;
            color: var(--color-ink);
        }
        .modal-popup p {
            margin: 8px 0;
            color: #555;
            line-height: 1.6;
        }
        .modal-popup button {
            margin-top: 20px;
            min-width: 120px;
        }
        .modal-overlay-bg {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(85, 107, 47, 0.45);
            z-index: 1999;
            animation: fadeIn 0.3s ease-out;
        }
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translate(-50%, -60%);
            }
            to {
                opacity: 1;
                transform: translate(-50%, -50%);
            }
        }
        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }
    </style>
</head>

<body>
    <div class="container">
        <div style="margin-bottom: 1.5rem; text-align: left; max-width: 680px; margin-left: auto; margin-right: auto;">
            <a href="index.jsp" style="text-decoration: none; color: var(--color-primary); font-weight: 500; display: inline-flex; align-items: center; gap: 4px;">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
                Back to Home
            </a>
        </div>
        <div class="card" style="max-width: 680px; margin: 0 auto;">
            <span class="badge">Create account</span>
            <h1>Register as a farmer or customer</h1>
            <p class="muted">Choose the role that matches how you want to use FarmDirect.</p>
            <% String flashType=null; String flashMessage=null; Object
                sessionFlashType=session.getAttribute("FLASH_TYPE"); Object
                sessionFlashMessage=session.getAttribute("FLASH_MESSAGE"); if (sessionFlashType instanceof String) {
                flashType=(String) sessionFlashType; } if (sessionFlashMessage instanceof String) {
                flashMessage=(String) sessionFlashMessage; } if (flashMessage==null || flashMessage.isBlank()) { String
                error=request.getParameter("error"); String message=request.getParameter("message"); if (error !=null &&
                !error.isBlank()) { flashType="error" ; flashMessage=error; } else if (message !=null &&
                !message.isBlank()) { flashType="success" ; flashMessage=message; } } if (flashMessage !=null &&
                !flashMessage.isBlank()) { session.removeAttribute("FLASH_TYPE");
                session.removeAttribute("FLASH_MESSAGE"); } String flashCss="flash" ; if (flashMessage==null ||
                flashMessage.isBlank()) { flashCss +=" hidden" ; } else if ("error".equalsIgnoreCase(flashType)) {
                flashCss +=" error" ; } else { flashCss +=" success" ; } String safeFlash=flashMessage==null ? "" :
                flashMessage .replace("&", "&amp;" ) .replace("<", "&lt;" ) .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#x27;");
                %>
                <div id="flash-message" class="<%= flashCss %>" style="display: none;">
                    <%= safeFlash %>
                </div>
                <form id="signupForm" method="post" action="api/auth/signup" class="grid grid-2" style="gap: 16px;" onsubmit="return validateForm(event)" novalidate>
                    <div>
                        <label for="fullName">Full name *</label>
                        <input id="fullName" name="fullName" type="text" placeholder="Your name" required>
                    </div>
                    <div>
                        <label for="email">Email address *</label>
                        <input id="email" name="email" type="email" placeholder="Enter your Email" required>
                    </div>
                    <div>
                        <label for="password">Password *</label>
                        <input id="password" name="password" type="password" placeholder="At least 8 characters"
                            minlength="8" required>
                    </div>
                    <div>
                        <label for="role">Account type *</label>
                        <select id="role" name="role" required>
                            <option value="">Select a role</option>
                            <option value="FARMER">Farmer</option>
                            <option value="CUSTOMER">Customer</option>
                        </select>
                    </div>
                    <div>
                        <label for="location">Location</label>
                        <input id="location" name="location" type="text" placeholder="Enter your location (e.g. City, State)">
                    </div>
                    <div>
                        <label for="phone">Phone Number</label>
                        <input id="phone" name="phone" type="tel" placeholder="Enter your phone number">
                    </div>
                    <div style="grid-column: 1 / -1;">
                        <button type="submit">Create account</button>
                    </div>
                </form>
                <p class="muted" style="margin-top: 16px;">Already registered? <a href="login.jsp">Login</a></p>
        </div>
    </div>

    <script>
        function validateForm(event) {
            event.preventDefault();

            const fullName = document.getElementById('fullName').value.trim();
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();
            const role = document.getElementById('role').value.trim();
            const location = document.getElementById('location').value.trim();
            const phone = document.getElementById('phone').value.trim();

            // Validate Full Name
            if (!fullName) {
                showPopupError("Full name is required.");
                return false;
            }
            if (fullName.length > 200) {
                showPopupError("Full name must not exceed 200 characters.");
                return false;
            }

            // Validate Email
            if (!email) {
                showPopupError("Email is required.");
                return false;
            }
            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                showPopupError("Invalid email format. Email must contain '@' and a domain (e.g., user@example.com).");
                return false;
            }
            if (email.length > 320) {
                showPopupError("Email is too long (max 320 characters).");
                return false;
            }

            // Validate Password
            if (!password) {
                showPopupError("Password is required.");
                return false;
            }
            if (password.length < 8) {
                showPopupError("Password must be at least 8 characters long.");
                return false;
            }

            // Validate Role
            if (!role) {
                showPopupError("Please select an account type (Farmer or Customer).");
                return false;
            }

            // Validate Location (optional but if provided, max 255)
            if (location && location.length > 255) {
                showPopupError("Location must not exceed 255 characters.");
                return false;
            }

            // Validate Phone (optional but if provided, must match pattern)
            if (phone) {
                const phonePattern = /^[0-9+\(\)\-\s]{7,20}$/;
                if (!phonePattern.test(phone)) {
                    showPopupError("Invalid Phone number");
                    return false;
                }
                if (phone.length > 50) {
                    showPopupError("Phone number is too long.");
                    return false;
                }
            }

            // If all validations pass, submit the form
            document.getElementById('signupForm').submit();
            return false;
        }

        function showPopupError(message) {
            const overlay = document.createElement('div');
            overlay.className = 'modal-overlay-bg';

            const popup = document.createElement('div');
            popup.className = 'modal-popup error';
            popup.innerHTML = `
                <h2>Registration Error</h2>
                <p>\${escapeHtml(message)}</p>
                <p style="font-size: 14px; color: #999; margin-top: 16px;">Please correct the above and try again.</p>
                <button onclick="document.getElementById('popup-overlay').remove(); document.getElementById('popup-modal').remove();">Okay</button>
            `;

            overlay.id = 'popup-overlay';
            popup.id = 'popup-modal';

            overlay.onclick = (e) => {
                if (e.target === overlay) {
                    overlay.remove();
                    popup.remove();
                }
            };

            document.body.appendChild(overlay);
            document.body.appendChild(popup);
        }

        function showPopupSuccess(message) {
            const overlay = document.createElement('div');
            overlay.className = 'modal-overlay-bg';

            const popup = document.createElement('div');
            popup.className = 'modal-popup success';
            popup.innerHTML = `
                <h2>Congratulations!</h2>
                <p>\${escapeHtml(message)}</p>
                <p style="font-size: 14px; color: #999; margin-top: 16px;">You will be redirected to the login page shortly...</p>
            `;

            document.body.appendChild(overlay);
            document.body.appendChild(popup);

            setTimeout(() => {
                window.location.href = 'login.jsp';
            }, 2000);
        }

        function escapeHtml(text) {
            const div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }

        document.addEventListener('DOMContentLoaded', function() {
            const flashElement = document.getElementById('flash-message');
            if (!flashElement) {
                return;
            }

            const message = flashElement.textContent.trim();
            const isError = flashElement.classList.contains('error');

            if (!message) {
                return;
            }

            if (isError) {
                showPopupError(message);
                return;
            }

            window.location.href = 'login.jsp';
        });
    </script>
</body>

</html>