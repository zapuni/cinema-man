<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirmation - Cinema Portal</title>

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
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px 60px;
        }

        .page-title {
            text-align: center;
            color: white;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 30px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
        }

        /* Info Card */
        .info-card {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
            margin-bottom: 24px;
        }

        .card-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 2px solid #e9ecef;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #f0f0f0;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: 600;
            color: #6c757d;
        }

        .info-value {
            color: var(--cinema-primary);
            font-weight: 500;
            text-align: right;
        }

        /* Loyalty Card Section */
        .loyalty-section {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 24px;
        }

        .loyalty-title {
            font-size: 1rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 12px;
        }

        .loyalty-input-group {
            display: flex;
            gap: 10px;
            margin-bottom: 12px;
        }

        .loyalty-input-group input {
            flex: 1;
            padding: 10px 14px;
            border: 2px solid #dee2e6;
            border-radius: 6px;
            font-size: 0.95rem;
        }

        .apply-btn {
            background: var(--cinema-accent);
            color: white;
            border: none;
            padding: 10px 24px;
            border-radius: 6px;
            font-weight: 600;
            white-space: nowrap;
            transition: all 0.3s ease;
        }

        .apply-btn:hover {
            background: #0a2847;
            transform: translateY(-2px);
        }

        .card-info {
            background: white;
            border-radius: 8px;
            padding: 12px;
            display: flex;
            justify-content: space-around;
            text-align: center;
        }

        .card-stat {
            flex: 1;
        }

        .card-stat-label {
            font-size: 0.8rem;
            color: #6c757d;
            margin-bottom: 4px;
        }

        .card-stat-value {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--cinema-secondary);
        }

        /* Price Summary */
        .price-summary {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
        }

        .price-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
            font-size: 1rem;
        }

        .price-row.total {
            border-top: 2px solid var(--cinema-secondary);
            border-bottom: none;
            padding-top: 16px;
            margin-top: 8px;
        }

        .price-label {
            font-weight: 600;
            color: #495057;
        }

        .price-value {
            font-weight: 600;
            color: var(--cinema-primary);
        }

        .price-row.total .price-label,
        .price-row.total .price-value {
            font-size: 1.3rem;
            color: var(--cinema-secondary);
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 16px;
            margin-top: 24px;
        }

        .confirm-btn {
            flex: 1;
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .confirm-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(233, 69, 96, 0.4);
        }

        .return-btn {
            background: white;
            color: var(--cinema-primary);
            border: 2px solid #dee2e6;
            padding: 16px 32px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s ease;
        }

        .return-btn:hover {
            background: #f8f9fa;
            border-color: var(--cinema-secondary);
            color: var(--cinema-secondary);
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .page-title {
                font-size: 2rem;
            }

            .action-buttons {
                flex-direction: column;
            }

            .loyalty-input-group {
                flex-direction: column;
            }

            .card-info {
                flex-direction: column;
                gap: 12px;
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
    <h1 class="page-title">Booking Confirmation</h1>

    <div class="row">
        <!-- Left Column: Booking Details -->
        <div class="col-lg-7 mb-4">
            <!-- Movie & Showtime Info -->
            <div class="info-card">
                <h3 class="card-title">Booking Details</h3>
                <div class="info-row">
                    <span class="info-label">Movie</span>
                    <span class="info-value">${selectedMovie.title}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Genre</span>
                    <span class="info-value">${selectedMovie.genre}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Director</span>
                    <span class="info-value">${selectedMovie.director}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Duration</span>
                    <span class="info-value">${selectedMovie.duration} mins</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Date & Time</span>
                    <span class="info-value">${selectedShowtime.startTime.toLocalDate()}, ${selectedShowtime.startTime.hour}h-${selectedShowtime.endTime.hour}h</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Theater</span>
                    <span class="info-value">${selectedShowtime.theater.name}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Selected Seats</span>
                    <span class="info-value">${selectedSeatSummary}</span>
                </div>
            </div>

            <!-- Loyalty Card Section -->
            <div class="loyalty-section">
                <form method="post" action="${pageContext.request.contextPath}/payment">
                    <h4 class="loyalty-title">Apply Loyalty Card</h4>
                    <div class="loyalty-input-group">
                        <input type="text" name="cardCode" placeholder="Enter loyalty card code" value="${param.cardCode}"/>
                        <button type="submit" formaction="${pageContext.request.contextPath}/confirm/submit" class="apply-btn">
                            Apply Card
                        </button>
                    </div>

                    <c:if test="${not empty card}">
                        <div class="card-info">
                            <div class="card-stat">
                                <div class="card-stat-label">Tier</div>
                                <div class="card-stat-value">${card.tier}</div>
                            </div>
                            <div class="card-stat">
                                <div class="card-stat-label">Points</div>
                                <div class="card-stat-value">${card.points}</div>
                            </div>
                            <div class="card-stat">
                                <div class="card-stat-label">Discount</div>
                                <div class="card-stat-value">${discountPercent}%</div>
                            </div>
                        </div>
                    </c:if>

                    <!-- Hidden Fields -->
                    <c:forEach items="${paramValues.seatId}" var="sid">
                        <input type="hidden" name="seatId" value="${sid}"/>
                        <input type="hidden" name="seatLabel_${sid}" value="${param['seatLabel_'.concat(sid)]}"/>
                        <input type="hidden" name="seatPrice_${sid}" value="${param['seatPrice_'.concat(sid)]}"/>
                    </c:forEach>
                    <input type="hidden" name="amount" value="${totalAmount}"/>
                    <input type="hidden" name="action" value="showPayment"/>
                </form>
            </div>
        </div>

        <!-- Right Column: Price Summary -->
        <div class="col-lg-5 mb-4">
            <div class="price-summary">
                <h3 class="card-title">Price Summary</h3>

                <div class="price-row">
                    <span class="price-label">Ticket Price</span>
                    <span class="price-value">${ticketPrice}</span>
                </div>
                <div class="price-row">
                    <span class="price-label">VAT (10%)</span>
                    <span class="price-value">${vatAmount}</span>
                </div>
                <div class="price-row">
                    <span class="price-label">Discount</span>
                    <span class="price-value">-${discountAmount}</span>
                </div>
                <div class="price-row total">
                    <span class="price-label">Total Amount</span>
                    <span class="price-value">${totalAmount}</span>
                </div>

                <!-- Action Buttons -->
                <form method="post" action="${pageContext.request.contextPath}/payment">
                    <c:forEach items="${paramValues.seatId}" var="sid">
                        <input type="hidden" name="seatId" value="${sid}"/>
                        <input type="hidden" name="seatLabel_${sid}" value="${param['seatLabel_'.concat(sid)]}"/>
                        <input type="hidden" name="seatPrice_${sid}" value="${param['seatPrice_'.concat(sid)]}"/>
                    </c:forEach>
                    <input type="hidden" name="amount" value="${totalAmount}"/>
                    <input type="hidden" name="action" value="showPayment"/>

                    <div class="action-buttons">
                        <button type="submit" class="confirm-btn">Proceed to Payment</button>
                    </div>
                </form>
<%--                <div class="action-buttons">--%>
<%--                    <a href="${pageContext.request.contextPath}/seats?showtimeId=${selectedShowtime.id}" class="return-btn">--%>
<%--                        Back to Seats--%>
<%--                    </a>--%>
<%--                </div>--%>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
