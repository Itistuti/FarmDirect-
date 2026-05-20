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
    <title>Services - FarmDirect</title>
    <base href="${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body class="landing-page">
    <nav class="navbar">
        <div class="container navbar-container">
            <a href="index.jsp" class="brand-logo">FarmDirect</a>
            <ul class="nav-links">
                <li><a href="index.jsp">Home</a></li>
                <li><a href="about.jsp">About Us</a></li>
                <li><a href="services.jsp" style="color: var(--color-primary);">Services</a></li>
                <li><a href="contact.jsp">Contact Us</a></li>
            </ul>
            <a href="<%= dashboardLink %>" class="btn-primary"><%= authBtnText %></a>
        </div>
    </nav>

    <div class="container" style="max-width: 900px; padding: 80px 20px;">
        <div style="text-align: center; margin-bottom: 48px;">
            <h1 style="font-size: 40px; color: var(--color-forest); margin-bottom: 16px;">Our Services</h1>
            <p style="font-size: 18px; color: #6b7280; max-width: 600px; margin: 0 auto;">Delivering a seamless farm-to-table experience</p>
        </div>
        
        <div class="card" style="padding: 48px; box-shadow: 0 12px 40px rgba(0,0,0,0.06);">
            <p style="font-size: 18px; line-height: 1.8; color: #4b5563; text-align: justify;">
                <strong style="color: #166534; font-size: 20px;">FarmDirect</strong> is a reliable platform that connects farmers directly with customers, ensuring fair pricing, fresh products, and a transparent buying process. It offers a simple and convenient way for farmers to manage their products and for customers to browse, order, and track vegetables with ease. By eliminating middlemen, FarmDirect supports local farmers while providing customers with better quality and value, making it a smart and efficient choice for everyday vegetable shopping.
            </p>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 24px; margin-top: 48px;">
                <div style="background: #e0f8e6; padding: 24px; border-radius: 12px; text-align: left;">
                    <strong style="color: #166534; font-size: 18px; display: block; margin-bottom: 8px;">1. Fresh & Quality Produce</strong>
                    <p style="color: #4b5563; margin: 0; font-size: 15px;">Ensures vegetables are fresh, directly sourced from farmers.</p>
                </div>
                
                <div style="background: #e0f8e6; padding: 24px; border-radius: 12px; text-align: left;">
                    <strong style="color: #166534; font-size: 18px; display: block; margin-bottom: 8px;">2. Real-Time Product Availability</strong>
                    <p style="color: #4b5563; margin: 0; font-size: 15px;">Customers can see what is available right now from farmers.</p>
                </div>

                <div style="background: #e0f8e6; padding: 24px; border-radius: 12px; text-align: left;">
                    <strong style="color: #166534; font-size: 18px; display: block; margin-bottom: 8px;">3. Order Tracking</strong>
                    <p style="color: #4b5563; margin: 0; font-size: 15px;">Users can track their orders from confirmation to delivery/pickup.</p>
                </div>

                <div style="background: #e0f8e6; padding: 24px; border-radius: 12px; text-align: left;">
                    <strong style="color: #166534; font-size: 18px; display: block; margin-bottom: 8px;">4. Cash on Delivery / Offline Payment</strong>
                    <p style="color: #4b5563; margin: 0; font-size: 15px;">Customers can pay when receiving or collecting the vegetables.</p>
                </div>

                <div style="background: #e0f8e6; padding: 24px; border-radius: 12px; text-align: left;">
                    <strong style="color: #166534; font-size: 18px; display: block; margin-bottom: 8px;">5. Farmer Product Management</strong>
                    <p style="color: #4b5563; margin: 0; font-size: 15px;">Farmers can easily add, update, and manage their products.</p>
                </div>

                <div style="background: #e0f8e6; padding: 24px; border-radius: 12px; text-align: left;">
                    <strong style="color: #166534; font-size: 18px; display: block; margin-bottom: 8px;">6. Transparent Pricing</strong>
                    <p style="color: #4b5563; margin: 0; font-size: 15px;">No hidden charges, prices are set fairly between farmer and customer.</p>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer" style="padding: 24px 16px;">
        <div class="container" style="text-align: center; color: #9ca3af;">
            <p style="margin: 0;">&copy; 2026 FarmDirect. All rights reserved. Connecting farms to tables.</p>
        </div>
    </footer>
</body>
</html>
