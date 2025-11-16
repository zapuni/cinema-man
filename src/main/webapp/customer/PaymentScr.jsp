<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment - Cinema Portal</title>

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
            overflow-y: auto;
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
            max-width: 1100px;
            margin: 30px auto 40px;
            padding: 0 20px;
        }

        .page-title {
            text-align: center;
            color: white;
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 24px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
        }

        /* Compact Info Card */
        .booking-summary {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
            margin-bottom: 20px;
        }

        .summary-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 12px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e9ecef;
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px 20px;
            font-size: 0.9rem;
        }

        .summary-item {
            display: flex;
            gap: 8px;
        }

        .summary-label {
            font-weight: 600;
            color: #6c757d;
            white-space: nowrap;
        }

        .summary-value {
            color: var(--cinema-primary);
            font-weight: 500;
        }

        /* Total Amount Highlight */
        .total-highlight {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            padding: 16px;
            border-radius: 8px;
            text-align: center;
            margin: 16px 0;
        }

        .total-label {
            font-size: 0.9rem;
            opacity: 0.95;
            margin-bottom: 4px;
        }

        .total-amount {
            font-size: 2rem;
            font-weight: 700;
        }

        /* Payment Method Section */
        .payment-section {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
        }

        .section-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 16px;
        }

        .payment-methods {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            margin-bottom: 24px;
        }

        .payment-option {
            position: relative;
        }

        .payment-option input[type="radio"] {
            position: absolute;
            opacity: 0;
        }

        .payment-option label {
            display: block;
            padding: 16px;
            background: #f8f9fa;
            border: 2px solid #dee2e6;
            border-radius: 8px;
            text-align: center;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .payment-option input[type="radio"]:checked + label {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            border-color: var(--cinema-secondary);
            transform: scale(1.05);
        }

        .payment-option label:hover {
            border-color: var(--cinema-secondary);
            transform: translateY(-2px);
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 16px;
        }

        .pay-btn {
            flex: 1;
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .pay-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(233, 69, 96, 0.4);
        }

        .return-link {
            background: white;
            color: var(--cinema-primary);
            border: 2px solid #dee2e6;
            padding: 14px 32px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s ease;
        }

        .return-link:hover {
            background: #f8f9fa;
            border-color: var(--cinema-secondary);
            color: var(--cinema-secondary);
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .page-title {
                font-size: 1.8rem;
            }

            .summary-grid {
                grid-template-columns: 1fr;
                gap: 10px;
            }

            .payment-methods {
                grid-template-columns: 1fr;
            }

            .action-buttons {
                flex-direction: column;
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
    <!-- Page Title -->
    <h1 class="page-title">Complete Payment</h1>

    <div class="row">
        <!-- Left Column: Booking Summary -->
        <div class="col-lg-6 mb-3">
            <div class="booking-summary">
                <h3 class="summary-title">Booking Summary</h3>
                <div class="summary-grid">
                    <div class="summary-item">
                        <span class="summary-label">Movie:</span>
                        <span class="summary-value">${selectedMovie.title}</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Genre:</span>
                        <span class="summary-value">${selectedMovie.genre}</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Date:</span>
                        <span class="summary-value">${selectedShowtime.startTime.toLocalDate()}</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Time:</span>
                        <span class="summary-value">${selectedShowtime.startTime.hour}h-${selectedShowtime.endTime.hour}h</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Theater:</span>
                        <span class="summary-value">${selectedShowtime.theater.name}</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Duration:</span>
                        <span class="summary-value">${selectedMovie.duration} mins</span>
                    </div>
                </div>
                <div class="summary-item mt-3">
                    <span class="summary-label">Seats:</span>
                    <span class="summary-value">${selectedSeatSummary}</span>
                </div>
            </div>

            <!-- Total Amount -->
            <div class="total-highlight">
                <div class="total-label">Total Amount</div>
                <div class="total-amount">${totalAmount} VND</div>
            </div>
        </div>

        <!-- Right Column: Payment Method -->
        <div class="col-lg-6 mb-3">
            <div class="payment-section">
                <h3 class="section-title">Select Payment Method</h3>

                <form method="post" action="${pageContext.request.contextPath}/payment">
                    <!-- Hidden Fields -->
                    <c:forEach items="${paramValues.seatId}" var="sid">
                        <input type="hidden" name="seatId" value="${sid}"/>
                        <input type="hidden" name="seatLabel_${sid}" value="${param['seatLabel_'.concat(sid)]}"/>
                        <input type="hidden" name="seatPrice_${sid}" value="${param['seatPrice_'.concat(sid)]}"/>
                    </c:forEach>
                    <input type="hidden" name="amount" value="${totalAmount}"/>

                    <!-- Payment Methods -->
                    <div class="payment-methods">
                        <div class="payment-option">
                            <input type="radio" id="bank" name="paymentMethod" value="BANK" checked>
                            <label for="bank">Bank Transfer</label>
                        </div>
                        <div class="payment-option">
                            <input type="radio" id="momo" name="paymentMethod" value="MOMO">
                            <label for="momo">MoMo Wallet</label>
                        </div>
                        <div class="payment-option">
                            <input type="radio" id="vnpay" name="paymentMethod" value="VNPAY">
                            <label for="vnpay">VNPay</label>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="action-buttons">
                        <button type="submit" class="pay-btn">Pay Now</button>
<%--                        <a href="${pageContext.request.contextPath}/confirm" class="return-link">Back</a>--%>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
