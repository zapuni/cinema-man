<jsp:useBean id="selectedShowtime" scope="request" type="com.cinema.Model.Showtime"/>
<jsp:useBean id="selectedMovie" scope="request" type="com.cinema.Model.Movie"/>
<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seat - Cinema Portal</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --cinema-primary: #1a1a2e;
            --cinema-secondary: #e94560;
            --cinema-accent: #0f3460;
            --cinema-light: #f8f9fa;
            --seat-available: #4caf50;
            --seat-selected: #ffc107;
            --seat-selected-curr: #c4fa02;
            --seat-sold: #f44336;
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

        /* Page Content */
        .content-container {
            max-width: 1000px;
            margin: 25px auto;
            padding: 0 20px 40px;
        }

        .page-title {
            text-align: center;
            color: white;
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
        }

        /* Movie Info Card */
        .movie-info-card {
            background: white;
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 20px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
        }

        .movie-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 6px;
        }

        .movie-meta {
            color: #6c757d;
            font-size: 0.85rem;
            line-height: 1.5;
        }

        /* Seat Selection Section */
        .seat-section {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
            margin-bottom: 20px;
        }

        .section-label {
            font-size: 1rem;
            font-weight: 600;
            color: var(--cinema-primary);
            margin-bottom: 15px;
        }

        /* Screen */
        .screen-container {
            text-align: center;
            margin-bottom: 20px;
        }

        .screen {
            background: linear-gradient(to bottom, #f0f0f0, #d0d0d0);
            padding: 10px;
            border-radius: 50% 50% 0 0;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            max-width: 350px;
            margin: 0 auto 8px;
            font-weight: 600;
            font-size: 0.9rem;
            color: #666;
        }

        /* Seat Table */
        .seat-table-container {
            display: flex;
            justify-content: center;
            margin-bottom: 20px;
        }

        #seatTable {
            border-collapse: separate;
            border-spacing: 3px;
            background: transparent;
        }

        #seatTable th {
            background: var(--cinema-primary);
            color: white;
            padding: 6px 10px;
            font-weight: 600;
            font-size: 0.85rem;
            border-radius: 4px;
        }

        .seatCell {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            font-weight: 600;
            font-size: 0.8rem;
            border: 2px solid transparent;
            user-select: none;
        }

        .seatCell:not([data-disabled="true"]):hover {
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .seatCell label {
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            height: 100%;
            margin: 0;
        }

        /* Seat Status Colors */
        .seat-available {
            background-color: var(--seat-available) !important;
            color: white;
        }

        .seat-selected {
            background-color: var(--seat-selected) !important;
            color: #333;
            border-color: #ff9800;
        }

        .seat-selected-curr {
            background-color: var(--seat-selected-curr) !important;
            color: #333;
            border: 3px solid rgba(255,98,0,0.99);
        }

        .seat-sold {
            background-color: var(--seat-sold) !important;
            color: white;
            opacity: 0.6;
            cursor: not-allowed;
        }

        /* Legend */
        .legend-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .legend-box {
            width: 25px;
            height: 25px;
            border-radius: 6px;
            border: 2px solid transparent;
        }

        .legend-label {
            font-size: 0.85rem;
            color: #495057;
            font-weight: 500;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .submit-btn {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            border: none;
            padding: 10px 32px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(233, 69, 96, 0.4);
        }

        .return-btn {
            display: inline-block;
            background: white;
            color: var(--cinema-primary);
            border: 2px solid var(--cinema-primary);
            padding: 10px 32px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .return-btn:hover {
            background: var(--cinema-primary);
            color: white;
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .content-container {
                margin: 20px auto;
            }

            .page-title {
                font-size: 1.7rem;
                margin-bottom: 15px;
            }

            .seat-section {
                padding: 15px;
            }

            .seatCell {
                width: 32px;
                height: 32px;
                font-size: 0.7rem;
            }

            #seatTable th {
                padding: 5px 7px;
                font-size: 0.75rem;
            }

            .legend-container {
                gap: 12px;
            }

            .legend-box {
                width: 22px;
                height: 22px;
            }

            .legend-label {
                font-size: 0.8rem;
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
    <h1 class="page-title">Select Your Seat</h1>

    <!-- Movie Info Card -->
    <div class="movie-info-card">
        <div class="movie-title">${selectedMovie.title}</div>
        <div class="movie-meta">
            ${selectedMovie.genre} • ${selectedMovie.director} • ${selectedMovie.duration} mins<br>
            ${selectedShowtime.startTime.toLocalDate()} • ${selectedShowtime.startTime.hour}h-${selectedShowtime.endTime.hour}h • ${selectedShowtime.theater.name}
        </div>
    </div>

    <!-- Seat Selection Section -->
    <div class="seat-section">
        <div class="section-label">Choose your seats</div>

        <!-- Screen -->
        <div class="screen-container">
            <div class="screen">SCREEN</div>
        </div>

        <!-- Seat Table -->
        <form method="post" action="${pageContext.request.contextPath}/seats">
            <div class="seat-table-container">
                <table id="seatTable">
                    <tr>
                        <th>Row/Number</th><th>1</th><th>2</th><th>3</th><th>4</th><th>5</th>
                    </tr>
                    <jsp:useBean id="listSeat" scope="request" type="java.util.List"/>
                    <c:forEach items="${listSeat}" var="s" varStatus="vs">
                        <c:if test="${vs.index % 5 == 0}">
                            <tr>
                            <th>${s.row}</th>
                        </c:if>
                        <td class="seatCell ${s.status eq 'sold' ? 'seat-sold' : (s.status eq 'selected' ? 'seat-selected' : 'seat-available')}"
                            data-initial="${s.status}"
                            ${s.status ne 'available' ? 'data-disabled="true"' : ''}>
                            <label>
                                <input type="checkbox" class="seatChk" name="seatId" value="${s.id}"
                                    ${s.status ne 'available' ? 'disabled' : ''}
                                       data-label="${s.row}${s.number}"
                                       data-price="${s.price}"
                                       style="display: none;" />
                                <input type="hidden" name="seatLabel_${s.id}" value="${s.row}${s.number}" />
                                <input type="hidden" name="seatPrice_${s.id}" value="${s.price}" />
                                    ${s.row}${s.number}
                            </label>
                        </td>
                        <c:if test="${vs.index % 5 == 4}">
                            </tr>
                        </c:if>
                    </c:forEach>
                </table>
            </div>

            <!-- Legend -->
            <div class="legend-container">
                <div class="legend-item">
                    <div class="legend-box seat-available"></div>
                    <span class="legend-label">Available</span>
                </div>
                <div class="legend-item">
                    <div class="legend-box seat-selected" style="border-color: rgba(255,98,0,0.99);"></div>
                    <span class="legend-label">Selected</span>
                </div>
                <div class="legend-item">
                    <div class="legend-box seat-sold" style="opacity: 0.6;"></div>
                    <span class="legend-label">Sold</span>
                </div>
            </div>

            <!-- Action Buttons -->
            <input type="hidden" name="showtimeId" value="${selectedShowtime.id}" />
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/showtimes?movieId=${selectedMovie.id}" class="return-btn">
                    Back to Showtimes
                </a>
                <button type="submit" class="submit-btn">Confirm Selection</button>
            </div>
        </form>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    (function(){
        const table = document.getElementById('seatTable');
        if(!table) return;
        const cells = table.getElementsByClassName('seatCell');

        for (let i = 0; i < cells.length; i++) {
            const cell = cells[i];
            const chk = cell.querySelector('.seatChk');
            if (!chk || chk.disabled) continue;

            const label = chk.parentElement;
            label.addEventListener('click', function(e){
                e.preventDefault();
                const clickedChk = this.querySelector('.seatChk');
                const c = this.closest('.seatCell');

                // Toggle checkbox
                clickedChk.checked = !clickedChk.checked;

                // Update cell class based on checkbox state
                if (clickedChk.checked) {
                    c.classList.remove('seat-available');
                    c.classList.add('seat-selected-curr');
                } else {
                    c.classList.remove('seat-selected-curr');
                    c.classList.add('seat-available');
                }
            });
        }
    })();
</script>
</body>
</html>
