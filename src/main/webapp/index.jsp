<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="agriconnect.farming.auth.SessionKeys" %>
<%
    String basePath = request.getContextPath();
    Object role = session.getAttribute(SessionKeys.USER_ROLE);
    boolean isLoggedIn = (role != null);
    String dashboardLink = isLoggedIn
            ? ("FARMER".equalsIgnoreCase(role.toString()) ? basePath + "/farmer-dashboard.jsp" : basePath + "/customer-dashboard.jsp")
            : basePath + "/login.jsp?force=true";
    String authBtnText = isLoggedIn ? "Go to Dashboard" : "Login / Sign Up";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FarmDirect - Fresh from Farm to Table</title>
    <base href="${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body class="landing-page">
    <nav class="navbar">
        <div class="container navbar-container">
            <a href="<%= basePath %>/index.jsp" class="brand-logo">FarmDirect</a>
            <ul class="nav-links">
                <li><a href="<%= basePath %>/index.jsp">Home</a></li>
                <li><a href="<%= basePath %>/about.jsp">About Us</a></li>
                <li><a href="<%= basePath %>/services.jsp">Services</a></li>
                <li><a href="<%= basePath %>/contact.jsp">Contact Us</a></li>
            </ul>
            <a href="<%= dashboardLink %>" class="btn-primary"><%= authBtnText %></a>
        </div>
    </nav>

    <header class="hero-section">
        <div class="container hero-content">
            <h1>Fresh Vegetables,<br>Directly from the Farm</h1>
            <p>Skip the middlemen. Connect directly with local farmers for the freshest, most affordable produce delivered straight to your door.</p>
            <div class="hero-buttons">
                <a href="<%= basePath %>/signup.jsp?type=customer&force=true" class="btn-primary btn-large">Shop Now</a>
                <a href="<%= basePath %>/signup.jsp?type=farmer&force=true" class="btn-secondary btn-large">Sell as Farmer</a>
            </div>
        </div>
    </header>

    <section id="about" class="how-it-works container">
        <h2 class="section-title">How It Works</h2>
        <div class="steps-grid">
            <div class="step-card">
                <h3>As a Farmer</h3>
                <p>List your freshly harvested vegetables directly on our platform at fair prices.</p>
            </div>
            <div class="step-card">
                <h3>As a Customer</h3>
                <p>Browse and order exactly what you need, supporting local agriculture while saving money.</p>
            </div>
            <div class="step-card">
                <h3>Direct Connection</h3>
                <p>You can buy and sell directly from the farm without any middle man.</p>
            </div>
        </div>
    </section>

    <section id="services" class="benefits-section">
        <div class="container">
            <h2 class="section-title">Why Choose FarmDirect?</h2>
            <div class="benefits-grid">
                <div class="benefit-item">
                    <h4>Direct Connection</h4>
                    <p>No intermediaries means better prices for you and fairer wages for the farmers.</p>
                </div>
                <div class="benefit-item">
                    <h4>Guaranteed Freshness</h4>
                    <p>Produce reaches you faster without sitting in wholesale markets or supermarket shelves.</p>
                </div>
                <div class="benefit-item">
                    <h4>Support Local</h4>
                    <p>Your purchases directly support the local farming community and promote sustainable agriculture.</p>
                </div>
            </div>
        </div>
    </section>

    <footer class="footer" style="padding: 24px 16px;">
        <div class="container" style="text-align: center; color: #9ca3af;">
            <p style="margin: 0;">&copy; 2026 FarmDirect. All rights reserved. Connecting farms to tables.</p>
        </div>
    </footer>
</body>
</html>
