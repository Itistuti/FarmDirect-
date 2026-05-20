<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="agriconnect.farming.auth.SessionKeys" %>
<%
    Object role = session.getAttribute(SessionKeys.USER_ROLE);
    boolean isLoggedIn = (role != null);
    String dashboardLink = isLoggedIn ? ("FARMER".equalsIgnoreCase(role.toString()) ? "farmer-dashboard.jsp" : "customer-dashboard.jsp") : "login.jsp";
    String authBtnText = isLoggedIn ? "Go to Dashboard" : "Login / Sign Up";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - FarmDirect</title>
    <base href="${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body class="landing-page">
    <nav class="navbar">
        <div class="container navbar-container">
            <a href="index.jsp" class="brand-logo">FarmDirect</a>
            <ul class="nav-links">
                <li><a href="index.jsp">Home</a></li>
                <li><a href="about.jsp" style="color: var(--color-primary);">About Us</a></li>
                <li><a href="services.jsp">Services</a></li>
                <li><a href="contact.jsp">Contact Us</a></li>
            </ul>
            <a href="<%= dashboardLink %>" class="btn-primary"><%= authBtnText %></a>
        </div>
    </nav>

    <div class="container" style="max-width: 800px; padding: 60px 20px;">
        <h1 style="font-size: 36px; color: var(--color-forest); margin-bottom: 32px; text-align: center;">About FarmDirect</h1>
        
        <div class="card" style="padding: 40px; font-size: 16px; line-height: 1.8; color: #4b5563;">
            <p style="margin-bottom: 24px;">FarmDirect is a platform designed to connect farmers directly with customers, eliminating the need for middlemen in the vegetable supply chain. Our goal is to ensure that farmers receive fair prices for their produce while customers gain access to fresh, affordable vegetables in a simple and convenient way. The system promotes transparency, efficiency, and direct communication, helping create a more balanced and trustworthy marketplace for everyday use.</p>

            <p style="margin-bottom: 24px;">As a farmer, you can create and manage your account, list your vegetables with details such as price and quantity, update or remove products, and monitor incoming orders while tracking your overall sales and earnings. This allows you to have full control over your products and pricing without relying on intermediaries.</p>

            <p style="margin-bottom: 24px;">As a customer, you can register and log in to browse a wide range of fresh vegetables, search products by name or category, view detailed product information, add items to your cart, place orders, and track the status of your purchases. You can also view your order history, making the entire shopping experience smooth, transparent, and user-friendly.</p>

            <p>Overall, FarmDirect aims to support local farmers, reduce unnecessary costs, and provide customers with a reliable and efficient way to purchase fresh vegetables directly from the source.</p>
        </div>
    </div>

    <footer class="footer" style="padding: 24px 16px;">
        <div class="container" style="text-align: center; color: #9ca3af;">
            <p style="margin: 0;">&copy; 2026 FarmDirect. All rights reserved. Connecting farms to tables.</p>
        </div>
    </footer>
</body>
</html>
