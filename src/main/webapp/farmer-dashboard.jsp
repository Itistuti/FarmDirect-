<%@ page import="agriconnect.farming.auth.SessionKeys" %>
    <%@ page import="java.net.URLEncoder" %>
        <%@ page import="java.nio.charset.StandardCharsets" %>
            <% Object role=session.getAttribute(SessionKeys.USER_ROLE); if (role==null ||
                !"FARMER".equalsIgnoreCase(role.toString())) { String msg=URLEncoder.encode("Please log in as a farmer",
                StandardCharsets.UTF_8); response.sendRedirect(request.getContextPath() + "/login.jsp?error=" + msg);
                return; } %>

                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>FarmDirect</title>
                    <base href="${pageContext.request.contextPath}/">
                    <link rel="stylesheet" href="assets/styles.css?v=<%= System.currentTimeMillis() %>">
                    <script src="assets/auth.js?v=<%= System.currentTimeMillis() %>" defer></script>
                    <script src="assets/farmer.js?v=<%= System.currentTimeMillis() %>" defer></script>
                    <style>
                        /* Make this dashboard wider than global container */
                        body[data-page="farmer-dashboard"] .container {
                            max-width: 1240px;
                        }

                        .farmer-dashboard {
                            display: grid;
                            grid-template-columns: 1fr 2fr;
                            gap: 24px;
                            margin-top: 24px;
                            align-items: start;
                        }

                        .main-column {
                            display: grid;
                            grid-template-columns: 1fr 1fr;
                            gap: 24px;
                            min-width: 0;
                            align-items: start;
                        }

                        @media (max-width: 900px) {
                            .farmer-dashboard {
                                grid-template-columns: 1fr;
                            }

                            .main-column {
                                grid-template-columns: 1fr;
                            }
                        }

                        .orders-section {
                            background: var(--color-surface);
                            border: 1px solid var(--color-border);
                            border-radius: 12px;
                            padding: 18px;
                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                        }

                        .orders-section .section-header {
                            margin-bottom: 16px;
                        }

                        .orders-list {
                            display: flex;
                            flex-direction: column;
                            gap: 10px;
                            max-height: 420px;
                            overflow-y: auto;
                        }

                        .order-card {
                            display: grid;
                            grid-template-columns: 1fr 1fr;
                            gap: 10px 16px;
                            padding: 12px 14px;
                            background: var(--color-surface-alt);
                            border: 1px solid var(--color-border);
                            border-radius: 8px;
                            font-size: 13px;
                        }

                        @media (max-width: 700px) {
                            .order-card {
                                grid-template-columns: 1fr;
                            }
                        }

                        .order-card-label {
                            font-size: 11px;
                            font-weight: 700;
                            text-transform: uppercase;
                            letter-spacing: 0.04em;
                            color: var(--color-muted);
                            margin-bottom: 2px;
                        }

                        .order-card-value {
                            color: var(--color-ink);
                            word-break: break-word;
                        }

                        .order-card-header {
                            grid-column: 1 / -1;
                            display: flex;
                            flex-wrap: wrap;
                            justify-content: space-between;
                            align-items: baseline;
                            gap: 8px;
                            padding-bottom: 8px;
                            margin-bottom: 4px;
                            border-bottom: 1px dashed var(--color-border);
                        }

                        .order-card-product {
                            font-weight: 700;
                            font-size: 15px;
                            color: var(--color-primary);
                        }

                        .order-card-date {
                            font-size: 12px;
                            color: var(--color-muted);
                        }

                        .sidebar-form {
                            background: var(--color-surface-alt);
                            border: 1px solid var(--color-border);
                            border-radius: 12px;
                            padding: 22px;
                            max-height: fit-content;
                            position: sticky;
                            top: 20px;
                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                        }

                        .sidebar-form h3 {
                            margin-top: 0;
                            font-size: 18px;
                            margin-bottom: 16px;
                            border-bottom: 2px solid var(--color-primary);
                            padding-bottom: 8px;
                        }

                        .form-group {
                            margin-bottom: 12px;
                        }

                        .form-group label {
                            display: block;
                            font-weight: 500;
                            margin-bottom: 4px;
                            font-size: 13px;
                            color: var(--color-ink);
                        }

                        .form-group input,
                        .form-group textarea,
                        .form-group select {
                            width: 100%;
                            padding: 10px;
                            border: 1px solid var(--color-border);
                            border-radius: 6px;
                            font-size: 13px;
                            font-family: inherit;
                            transition: all 0.3s ease;
                            background: var(--color-surface);
                        }

                        .form-group textarea {
                            resize: vertical;
                            min-height: 60px;
                        }

                        .form-group input:focus,
                        .form-group textarea:focus,
                        .form-group select:focus {
                            outline: none;
                            border-color: var(--color-primary);
                            box-shadow: 0 0 0 3px rgba(127, 176, 105, 0.1);
                            background: var(--color-surface);
                        }

                        .form-actions {
                            display: flex;
                            gap: 8px;
                            margin-top: 16px;
                        }

                        .form-actions button {
                            flex: 1;
                            padding: 11px;
                            border: none;
                            border-radius: 6px;
                            font-weight: 700;
                            cursor: pointer;
                            font-size: 13px;
                            transition: all 0.3s ease;
                        }

                        .form-actions .btn-submit {
                            background: var(--color-primary);
                            color: var(--color-offwhite);
                            box-shadow: 0 2px 6px rgba(85, 107, 47, 0.15);
                        }

                        .form-actions .btn-submit:hover {
                            background: #3F5122;
                            transform: translateY(-2px);
                            box-shadow: 0 4px 12px rgba(85, 107, 47, 0.25);
                        }

                        .form-actions .btn-cancel {
                            background: var(--color-surface);
                            color: var(--color-ink);
                        }

                        .form-actions .btn-cancel:hover {
                            background: rgba(127, 176, 105, 0.18);
                        }

                        .products-section {
                            background: var(--color-surface);
                            border: 1px solid var(--color-border);
                            border-radius: 12px;
                            padding: 18px;
                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                        }

                        .section-header {
                            display: flex;
                            justify-content: space-between;
                            align-items: center;
                            margin-bottom: 18px;
                            padding-bottom: 14px;
                            border-bottom: 3px solid var(--color-primary);
                        }

                        .section-header h2 {
                            margin: 0;
                            font-size: 22px;
                            font-weight: 700;
                            color: var(--color-ink);
                            letter-spacing: -0.3px;
                        }

                        .stats {
                            display: grid;
                            grid-template-columns: repeat(3, 1fr);
                            gap: 12px;
                            margin-bottom: 20px;
                        }

                        .stat-card {
                            background: linear-gradient(135deg, #556B2F 0%, #6B8239 100%);
                            color: var(--color-offwhite);
                            padding: 20px;
                            border-radius: 12px;
                            text-align: center;
                            box-shadow: 0 4px 12px rgba(85, 107, 47, 0.15);
                            transition: transform 0.3s ease, box-shadow 0.3s ease;
                        }

                        .stat-card:hover {
                            transform: translateY(-2px);
                            box-shadow: 0 6px 16px rgba(85, 107, 47, 0.25);
                        }

                        .stat-card .value {
                            font-size: 36px;
                            font-weight: bold;
                            display: block;
                        }

                        .stat-card .label {
                            font-size: 13px;
                            opacity: 0.95;
                            margin-top: 8px;
                            font-weight: 500;
                        }

                        .products-list {
                            display: grid;
                            gap: 12px;
                        }

                        .product-card {
                            background: var(--color-surface);
                            border: 1px solid var(--color-border);
                            border-radius: 12px;
                            padding: 18px;
                            display: grid;
                            grid-template-columns: 1fr auto;
                            gap: 16px;
                            align-items: start;
                            transition: transform 0.3s ease, box-shadow 0.3s ease, border-color 0.3s ease;
                            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                        }

                        .product-card:hover {
                            transform: translateY(-3px);
                            box-shadow: 0 8px 20px rgba(85, 107, 47, 0.12);
                            border-color: #7FB069;
                        }

                        .product-info {
                            display: grid;
                            gap: 8px;
                        }

                        .product-name {
                            font-size: 16px;
                            font-weight: 600;
                            color: var(--color-ink);
                        }

                        .product-meta {
                            display: flex;
                            gap: 12px;
                            font-size: 12px;
                            color: var(--color-muted);
                        }

                        .product-meta span {
                            display: flex;
                            align-items: center;
                            gap: 4px;
                        }

                        .product-category {
                            display: inline-block;
                            background: var(--color-surface-alt);
                            padding: 2px 8px;
                            border-radius: 4px;
                            font-size: 12px;
                            color: var(--color-muted);
                        }

                        .product-description {
                            font-size: 13px;
                            color: var(--color-muted);
                            margin-top: 8px;
                            line-height: 1.4;
                        }

                        .product-price {
                            font-size: 18px;
                            font-weight: bold;
                            color: var(--color-primary);
                            margin-top: 8px;
                        }

                        .product-stock {
                            background: var(--color-surface-alt);
                            padding: 8px;
                            border-radius: 4px;
                            margin-top: 8px;
                            font-size: 12px;
                        }

                        .product-stock.low {
                            background: #fff3cd;
                            color: #856404;
                        }

                        .product-stock.out {
                            background: #f8d7da;
                            color: #721c24;
                        }

                        .product-actions {
                            display: flex;
                            flex-direction: column;
                            gap: 8px;
                            min-width: 100px;
                        }

                        .product-actions button {
                            padding: 8px 12px;
                            border: none;
                            border-radius: 6px;
                            font-size: 12px;
                            font-weight: 600;
                            cursor: pointer;
                            transition: all 0.2s ease;
                        }

                        .btn-edit {
                            background: var(--color-surface-alt);
                            color: var(--color-ink);
                            border: 1px solid var(--color-border);
                        }

                        .btn-edit:hover {
                            background: #7FB069;
                            color: white;
                            border-color: #7FB069;
                            transform: translateY(-1px);
                        }

                        .btn-delete {
                            background: var(--color-warm);
                            color: var(--color-offwhite);
                        }

                        .btn-delete:hover {
                            background: #6B4627;
                            transform: translateY(-1px);
                            box-shadow: 0 4px 8px rgba(122, 82, 48, 0.2);
                        }

                        .empty-state {
                            text-align: center;
                            padding: 40px 20px;
                            color: var(--color-muted);
                        }

                        .empty-state-icon {
                            width: 72px;
                            height: 72px;
                            margin: 0 auto 16px;
                            border-radius: 50%;
                            background: rgba(127, 176, 105, 0.2);
                            border: 2px solid var(--color-primary);
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-size: 14px;
                            font-weight: 700;
                            color: var(--color-forest);
                            line-height: 1;
                        }

                        #flash-message {
                            margin-bottom: 16px;
                        }

                        .hidden {
                            display: none;
                        }

                        /* Custom Modal Popups styling */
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

                <body data-page="farmer-dashboard">
                    <div class="container">
                        <div class="card">
                            <div class="actions" style="justify-content: space-between; align-items: center;">
                                <div>
                                    <span class="badge">Farmer Dashboard</span>
                                    <h1 id="welcome-message">Your Farm</h1>
                                    <p class="muted">Manage your vegetable listings and inventory</p>
                                    <% String loc = (String) session.getAttribute(SessionKeys.USER_LOCATION);
                                       if(loc != null && !loc.trim().isEmpty()) { %>
                                        <p class="muted" style="margin-top: 4px;"><strong>Location:</strong> <%= loc %></p>
                                    <% } %>
                                    <% String phone = (String) session.getAttribute(SessionKeys.USER_PHONE);
                                       if(phone != null && !phone.trim().isEmpty()) { %>
                                        <p class="muted" style="margin-top: 4px;"><strong>Phone:</strong> <%= phone %></p>
                                    <% } %>
                                </div>
                                <button type="button" onclick="logout()" style="max-width: 180px;">Logout</button>
                            </div>

                            <div id="flash-message" class="flash"></div>

                            <div class="farmer-dashboard">
                                <!-- Sidebar Form -->
                                <aside class="sidebar-form">
                                    <h3 id="form-title">Add New Product</h3>
                                    <form id="product-form">
                                        <div class="form-group">
                                            <label for="product-name">Product Name *</label>
                                            <input id="product-name" name="name" type="text"
                                                placeholder="Enter product name" required>
                                        </div>

                                        <div class="form-group">
                                            <label for="product-category">Category *</label>
                                            <select id="product-category" name="category" required>
                                                <option value="">Select a category</option>
                                                <option value="Leafy Greens">Leafy Greens</option>
                                                <option value="Root Vegetables">Root Vegetables</option>
                                                <option value="Fruits">Fruits</option>
                                                <option value="Legumes">Legumes</option>
                                                <option value="Cruciferous">Cruciferous</option>
                                                <option value="Herbs">Herbs</option>
                                                <option value="Other">Other</option>
                                            </select>
                                        </div>

                                        <div class="form-group">
                                            <label for="product-description">Description</label>
                                            <textarea id="product-description" name="description"
                                                placeholder="Enter product description"></textarea>
                                        </div>

                                        <div class="form-group">
                                            <label for="product-price">Price (per kilogram) *</label>
                                            <input id="product-price" name="price" type="number" step="0.01" min="0.01"
                                                placeholder="0.00" required>
                                        </div>

                                        <div class="form-group">
                                            <label for="product-stock">Stock Quantity (in kg) *</label>
                                            <input id="product-stock" name="stock" type="number" min="0" placeholder="0"
                                                required>
                                        </div>

                                        <div class="form-actions">
                                            <button type="submit" class="btn-submit" id="form-submit-btn">Add
                                                Product</button>
                                            <button type="button" class="btn-cancel hidden" id="form-cancel-btn"
                                                onclick="cancelEdit()">Cancel</button>
                                        </div>
                                    </form>
                                </aside>

                                <div class="main-column">
                                    <!-- All customer orders (this farmer's products only) -->
                                    <section class="orders-section" aria-labelledby="orders-heading">
                                        <div class="section-header">
                                            <h2 id="orders-heading">Customer orders <span
                                                    style="font-size: 16px; font-weight: normal; color: #666; margin-left: 8px;">(<span
                                                    id="stat-orders">0</span>)</span></h2>
                                        </div>
                                        <div id="orders-container" class="orders-list">
                                            <p class="muted" style="margin: 0 0 12px; font-size: 14px;">Loading orders...</p>
                                        </div>
                                    </section>

                                    <!-- Products Section -->
                                    <section class="products-section">
                                        <div class="section-header">
                                            <h2>Your Products <span
                                                    style="font-size: 16px; font-weight: normal; color: #666; margin-left: 8px;">(Total:
                                                    <span id="stat-total">0</span>)</span></h2>
                                        </div>

                                        <div id="products-container" class="products-list">
                                            <div class="empty-state">
                                                <p>No products yet. Add your first vegetable listing to get started!</p>
                                            </div>
                                        </div>
                                    </section>
                                </div>
                            </div>
                        </div>
                    </div>
                </body>

                </html>