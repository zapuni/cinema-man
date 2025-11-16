<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Home - Cinema Portal</title>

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
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(26, 26, 46, 0.85), rgba(15, 52, 96, 0.85)),
            url('${pageContext.request.contextPath}/img/background.jfif') center/cover fixed;
            min-height: 100vh;
        }

        /* Navbar Styling */
        .navbar {
            background: rgba(26, 26, 46, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.3);
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.4rem;
            color: white !important;
        }

        .navbar-text {
            color: rgba(255, 255, 255, 0.9) !important;
        }

        .btn-logout {
            background: var(--cinema-secondary);
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-logout:hover {
            background: #d63447;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(233, 69, 96, 0.3);
        }

        /* Hero Section */
        .hero-section {
            padding: 40px 0 30px;
            text-align: center;
            color: white;
        }

        .hero-section h1 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 10px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
        }

        .hero-section p {
            font-size: 1.05rem;
            opacity: 0.95;
            margin-bottom: 20px;
        }

        /* Dashboard Cards */
        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px 40px;
        }

        .action-card {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 16px;
            padding: 30px;
            margin-bottom: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .action-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 40px rgba(233, 69, 96, 0.2);
            border-color: var(--cinema-secondary);
        }

        .action-card h3 {
            color: var(--cinema-primary);
            font-weight: 700;
            margin-bottom: 10px;
            font-size: 1.3rem;
        }

        .action-card p {
            color: #6c757d;
            margin-bottom: 18px;
            font-size: 0.95rem;
        }

        .action-btn {
            display: inline-block;
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            padding: 12px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .action-btn:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(233, 69, 96, 0.4);
        }

        .secondary-links {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        .secondary-links h4 {
            color: var(--cinema-primary);
            font-weight: 700;
            margin-bottom: 20px;
        }

        .link-item {
            display: block;
            padding: 12px 16px;
            background: #f8f9fa;
            border-radius: 8px;
            color: var(--cinema-primary);
            text-decoration: none;
            margin-bottom: 10px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .link-item:hover {
            background: var(--cinema-secondary);
            color: white;
            transform: translateX(8px);
        }

        @media (max-width: 768px) {
            .hero-section {
                padding: 30px 0 20px;
            }

            .hero-section h1 {
                font-size: 1.8rem;
            }

            .hero-section p {
                font-size: 0.95rem;
            }

            .action-card {
                padding: 25px 20px;
            }
        }
    </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/customer/home">
            Cinema Portal
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item">
                    <span class="navbar-text me-3">Welcome, ${customer.name}</span>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/customer/logout" class="btn-logout">
                        Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="hero-section">
    <div class="container">
        <h1>Welcome Back!</h1>
        <p>Ready for your next movie experience?</p>
    </div>
</div>

<!-- Dashboard Content -->
<div class="dashboard-container">
    <div class="row">
        <!-- Main Action Card -->
        <div class="col-lg-8 mb-4">
            <div class="action-card">
                <h3>Book Your Tickets</h3>
                <p>Browse our latest movies and reserve your seats for an unforgettable cinema experience.</p>
                <a href="${pageContext.request.contextPath}/movies" class="action-btn">
                    Purchase Online Ticket
                </a>
            </div>
        </div>

<%--        <!-- Secondary Links -->--%>
<%--        <div class="col-lg-4 mb-4">--%>
<%--            <div class="secondary-links">--%>
<%--                <h4>Quick Links</h4>--%>
<%--                <a href="${pageContext.request.contextPath}/customer/bookings" class="link-item">--%>
<%--                    My Bookings--%>
<%--                </a>--%>
<%--                <a href="${pageContext.request.contextPath}/customer/profile" class="link-item">--%>
<%--                    My Profile--%>
<%--                </a>--%>
<%--                <a href="${pageContext.request.contextPath}/customer/loyalty" class="link-item">--%>
<%--                    Loyalty Card--%>
<%--                </a>--%>
<%--            </div>--%>
<%--        </div>--%>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
