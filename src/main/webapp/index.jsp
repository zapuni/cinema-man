<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cinema Management System - Welcome</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --cinema-primary: #1a1a2e;
            --cinema-secondary: #e94560;
            --cinema-accent: #0f3460;
            --cinema-light: #f8f9fa;
        }

        body {
            background: linear-gradient(135deg, var(--cinema-primary) 0%, var(--cinema-accent) 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .portal-container {
            max-width: 500px;
            width: 100%;
            padding: 20px;
        }

        .portal-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        .portal-header {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            padding: 40px 30px;
            text-align: center;
        }

        .portal-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .portal-header p {
            font-size: 0.95rem;
            opacity: 0.95;
            margin: 0;
        }

        .portal-body {
            padding: 30px;
        }

        .menu-card {
            background: white;
            border: 2px solid #e9ecef;
            border-radius: 12px;
            transition: all 0.3s ease;
            margin-bottom: 16px;
        }

        .menu-card:hover {
            border-color: var(--cinema-secondary);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(233, 69, 96, 0.15);
        }

        .menu-link {
            display: block;
            padding: 20px 24px;
            text-decoration: none;
            color: var(--cinema-primary);
            font-weight: 600;
            font-size: 1.05rem;
            position: relative;
        }

        .menu-link::after {
            content: '→';
            position: absolute;
            right: 24px;
            top: 50%;
            transform: translateY(-50%);
            opacity: 0;
            transition: all 0.3s ease;
            color: var(--cinema-secondary);
        }

        .menu-card:hover .menu-link::after {
            opacity: 1;
            right: 20px;
        }

        .menu-description {
            font-size: 0.85rem;
            color: #6c757d;
            font-weight: 400;
            margin-top: 4px;
        }

        @media (max-width: 576px) {
            .portal-header h1 {
                font-size: 1.5rem;
            }

            .portal-body {
                padding: 20px;
            }

            .menu-link {
                padding: 16px 20px;
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
<div class="portal-container">
    <div class="portal-card">
        <div class="portal-header">
            <h1>Cinema Portal</h1>
            <p>Welcome to Our Cinema Management System</p>
        </div>

        <div class="portal-body">
            <div class="menu-card">
                <a href="${pageContext.request.contextPath}/customer/login" class="menu-link">
                    Customer Login
                    <div class="menu-description">Access your account and bookings</div>
                </a>
            </div>

<%--            <div class="menu-card">--%>
<%--                <a href="${pageContext.request.contextPath}/customer/register" class="menu-link">--%>
<%--                    Customer Registration--%>
<%--                    <div class="menu-description">Create a new account to get started</div>--%>
<%--                </a>--%>
<%--            </div>--%>

            <div class="menu-card">
                <a href="${pageContext.request.contextPath}/staff/login" class="menu-link">
                    Staff Login
                    <div class="menu-description">Staff and management access</div>
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
