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
    <title>Login - FarmDirect</title>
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
        <div style="margin-bottom: 1.5rem; text-align: left; max-width: 560px; margin-left: auto; margin-right: auto;">
            <a href="index.jsp" style="text-decoration: none; color: var(--color-primary); font-weight: 500; display: inline-flex; align-items: center; gap: 4px;">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
                Back to Home
            </a>
        </div>
        <div class="card" style="max-width: 560px; margin: 0 auto;">
            <span class="badge">Login</span>
            <h1>Welcome to FarmDirect</h1>
            <p class="muted">Use your farmer or customer account to continue.</p>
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
                <form id="loginForm" method="post" action="api/auth/login" class="grid" style="gap: 16px;" onsubmit="return validateLogin(event)" novalidate>
                    <div>
                        <label for="email">Email address</label>
                        <input id="email" name="email" type="email" placeholder="Enter Your Email" required>
                    </div>
                    <div>
                        <label for="password">Password</label>
                        <input id="password" name="password" type="password" placeholder="Enter Your Password" required>
                    </div>
                    <button type="submit">Login</button>
                </form>
                <p class="muted" style="margin-top: 16px;">New here? <a href="signup.jsp">Create an account</a></p>
        </div>
    </div>

    <script>
        function validateLogin(event) {
            event.preventDefault();

            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();

            if (!email) {
                showPopupError('Email is required.');
                return false;
            }

            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                showPopupError("Invalid email format. Email must contain '@' and a domain (e.g., user@example.com).");
                return false;
            }

            if (email.length > 320) {
                showPopupError('Email is too long (max 320 characters).');
                return false;
            }

            if (!password) {
                showPopupError('Password is required.');
                return false;
            }

            if (password.length < 8) {
                showPopupError('Password must be at least 8 characters long.');
                return false;
            }

            // Submit via AJAX to show the welcome back success popup!
            fetch('api/auth/login', {
                method: 'POST',
                headers: {
                    'Accept': 'application/json',
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: new URLSearchParams({
                    email: email,
                    password: password
                })
            })
            .then(async response => {
                const data = await response.json();
                if (response.ok && data.success) {
                    showPopupSuccess('Login successful.', data.redirect);
                } else {
                    showPopupError(data.error || 'Unable to sign you in right now');
                }
            })
            .catch(error => {
                showPopupError('Network error. Please try again.');
            });

            return false;
        }

        function showPopupSuccess(message, redirectUrl = null) {
            const overlay = document.createElement('div');
            overlay.className = 'modal-overlay-bg';
            overlay.id = 'popup-overlay';

            const popup = document.createElement('div');
            popup.className = 'modal-popup success';
            popup.id = 'popup-modal';

            const isLogout = message.toLowerCase().includes('log out') || message.toLowerCase().includes('logged out') || message.toLowerCase().includes('logout');
            const isRegistration = message.toLowerCase().includes('register') || message.toLowerCase().includes('congratulations');

            if (isLogout) {
                popup.innerHTML = `
                    <h2>Successfully logged out</h2>
                    <p>\${escapeHtml(message)}</p>
                    <button onclick="document.getElementById('popup-overlay').remove(); document.getElementById('popup-modal').remove();">Okay</button>
                `;
            } else if (isRegistration) {
                popup.innerHTML = `
                    <h2>Registration Successful</h2>
                    <p>\${escapeHtml(message)}</p>
                    <button onclick="document.getElementById('popup-overlay').remove(); document.getElementById('popup-modal').remove();">Okay</button>
                `;
            } else {
                popup.innerHTML = `
                    <h2>Welcome back</h2>
                    <p>\${escapeHtml(message)}</p>
                    <p style="font-size: 14px; color: #999; margin-top: 16px;">Redirecting to your dashboard in a moment.</p>
                `;
            }

            overlay.onclick = (e) => {
                if (e.target === overlay) {
                    overlay.remove();
                    popup.remove();
                }
            };

            document.body.appendChild(overlay);
            document.body.appendChild(popup);

            if (redirectUrl) {
                setTimeout(() => {
                    window.location.href = redirectUrl;
                }, 2500);
            } else if (!isLogout && !isRegistration) {
                setTimeout(() => {
                    window.location.reload();
                }, 3000);
            } else {
                setTimeout(() => {
                    if (document.getElementById('popup-overlay')) {
                        overlay.remove();
                        popup.remove();
                    }
                }, 4000);
            }
        }

        function showPopupError(message) {
            const overlay = document.createElement('div');
            overlay.className = 'modal-overlay-bg';

            const popup = document.createElement('div');
            popup.className = 'modal-popup error';
            popup.innerHTML = `
                <h2>Login Error</h2>
                <p>\${escapeHtml(message)}</p>
                <p style="font-size: 14px; color: #999; margin-top: 16px;">Please check your email and password, then try again.</p>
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

        function escapeHtml(text) {
            const div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }

        // Check for flash messages from server
        document.addEventListener('DOMContentLoaded', function() {
            const flashElement = document.getElementById('flash-message');
            if (flashElement) {
                const message = flashElement.textContent.trim();
                const isSuccess = flashElement.classList.contains('success');

                if (message) {
                    if (isSuccess) {
                        showPopupSuccess(message);
                    } else {
                        showPopupError(message);
                    }
                }
            }
            // Clear URL parameters to prevent re-triggering popups on reload
            if (window.history.replaceState && window.location.search) {
                window.history.replaceState({}, document.title, window.location.pathname);
            }
        });
    </script>
</body>

</html>