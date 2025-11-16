<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Tickets - Cinema Portal</title>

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
            url('https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=1920') center/cover fixed;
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

        /* Page Content */
        .content-container {
            max-width: 1200px;
            margin: 30px auto 40px;
            padding: 0 20px;
        }

        /* Success Message */
        .success-banner {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            text-align: center;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 24px;
            box-shadow: 0 6px 20px rgba(40, 167, 69, 0.3);
        }

        .success-banner h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .success-banner p {
            font-size: 1rem;
            opacity: 0.95;
            margin: 0;
        }

        /* Ticket Container */
        .ticket-wrapper {
            background: white;
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            margin-bottom: 24px;
        }

        /* Movie Info Section */
        .movie-info-section {
            background: linear-gradient(135deg, var(--cinema-primary) 0%, var(--cinema-accent) 100%);
            color: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 24px;
        }

        .movie-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .movie-details {
            font-size: 0.95rem;
            opacity: 0.95;
        }

        /* Tickets Grid */
        .tickets-header {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 2px solid #e9ecef;
        }

        .tickets-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .ticket-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border: 2px dashed var(--cinema-accent);
            border-radius: 12px;
            padding: 16px;
            transition: all 0.3s ease;
        }

        .ticket-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
        }

        .ticket-number {
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--cinema-secondary);
            margin-bottom: 8px;
        }

        .ticket-detail {
            display: flex;
            justify-content: space-between;
            padding: 6px 0;
            border-bottom: 1px solid #dee2e6;
            font-size: 0.9rem;
        }

        .ticket-detail:last-child {
            border-bottom: none;
        }

        .ticket-label {
            font-weight: 600;
            color: #6c757d;
        }

        .ticket-value {
            font-weight: 600;
            color: var(--cinema-primary);
        }

        /* Total Section */
        .total-section {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
        }

        .total-label {
            font-size: 1rem;
            opacity: 0.95;
            margin-bottom: 4px;
        }

        .total-amount {
            font-size: 2rem;
            font-weight: 700;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 16px;
            margin-top: 24px;
        }

        .print-btn {
            background: linear-gradient(135deg, #e94560 0%, #FF1C1CFF 100%);
            color: white;
            border: none;
            padding: 14px 40px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .print-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(15, 52, 96, 0.4);
        }

        .home-btn {
            background: white;
            color: var(--cinema-primary);
            border: 2px solid #dee2e6;
            padding: 14px 40px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }

        .home-btn:hover {
            background: #f8f9fa;
            border-color: var(--cinema-secondary);
            color: var(--cinema-secondary);
            transform: translateY(-2px);
        }

        /* Print Styles */
        @media print {
            body {
                background: white;
            }

            .navbar,
            .action-buttons,
            .success-banner {
                display: none;
            }

            .content-container {
                max-width: 100%;
                margin: 0;
            }

            .ticket-wrapper {
                box-shadow: none;
                border: 2px solid #333;
            }
        }

        @media (max-width: 768px) {
            .success-banner h1 {
                font-size: 1.6rem;
            }

            .tickets-grid {
                grid-template-columns: 1fr;
            }

            .action-buttons {
                flex-direction: column;
            }

            .print-btn,
            .home-btn {
                width: 100%;
            }

            .total-amount {
                font-size: 1.6rem;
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

<div class="content-container">
    <!-- Success Banner -->
    <div class="success-banner">
        <h1>Payment Successful!</h1>
        <p>Your booking has been confirmed. Please save or print your e-tickets below.</p>
    </div>

    <!-- Ticket Container -->
    <div class="ticket-wrapper">
        <!-- Movie Information -->
        <div class="movie-info-section">
            <div class="movie-title">${selectedMovie.title}</div>
            <div class="movie-details">
                ${selectedMovie.genre} - ${selectedMovie.director} - ${selectedMovie.duration} mins
            </div>
            <div class="movie-details mt-2">
                ${selectedShowtime.startTime.toLocalDate()} - ${selectedShowtime.startTime.hour}h-${selectedShowtime.endTime.hour}h - ${selectedShowtime.theater.name}
            </div>
        </div>

        <!-- Tickets Section -->
        <div class="tickets-header">
            Your E-Tickets (${ticketIdList.size()})
        </div>

        <div class="tickets-grid">
            <c:forEach items="${ticketIdList}" var="ticketId" varStatus="status">
                <div class="ticket-card">
                    <div class="ticket-number">TICKET #${status.index + 1}</div>
                    <div class="ticket-detail">
                        <span class="ticket-label">Ticket ID:</span>
                        <span class="ticket-value">${ticketId}</span>
                    </div>
                    <div class="ticket-detail">
                        <span class="ticket-label">Seat:</span>
                        <span class="ticket-value">${seatLabels[status.index]}</span>
                    </div>
                    <div class="ticket-detail">
                        <span class="ticket-label">Price:</span>
                        <span class="ticket-value">${pricePerSeat} VND</span>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Total Amount -->
        <div class="total-section">
            <div class="total-label">Total Amount Paid</div>
            <div class="total-amount">${totalAmount} VND</div>
        </div>
    </div>

    <!-- Action Buttons -->
    <div class="action-buttons">
        <a href="${pageContext.request.contextPath}/customer/home" class="home-btn">Return to Home</a>
        <button class="print-btn" onclick="window.print()">Print Tickets</button>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
