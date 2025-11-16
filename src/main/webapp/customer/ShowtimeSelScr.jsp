<jsp:useBean id="selectedMovie" scope="request" type="com.cinema.Model.Movie"/>
<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Showtime - Cinema Portal</title>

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

        /* Page Content */
        .content-container {
            max-width: 1200px;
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

        /* Movie Banner */
        .movie-banner {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            margin-bottom: 25px;
        }

        .banner-content {
            display: flex;
            gap: 25px;
            padding: 20px;
        }

        .banner-poster {
            flex-shrink: 0;
            width: 160px;
            height: 240px;
            border-radius: 12px;
            overflow: hidden;
        }

        .banner-poster img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .banner-details {
            flex-grow: 1;
        }

        .banner-title {
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 12px;
        }

        .banner-meta {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 12px;
            font-size: 0.9rem;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .meta-label {
            font-weight: 600;
            color: #6c757d;
        }

        .meta-value {
            color: var(--cinema-primary);
            font-weight: 500;
        }

        .banner-description {
            color: #495057;
            line-height: 1.5;
            margin-top: 10px;
            font-size: 0.9rem;
        }

        /* Showtime Section */
        .showtime-section {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            margin-bottom: 25px;
        }

        .section-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 15px;
        }

        /* Table Styling */
        .showtime-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 8px;
            overflow: hidden;
        }

        .showtime-table thead {
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
        }

        .showtime-table th {
            padding: 12px;
            text-align: left;
            font-weight: 600;
            font-size: 0.85rem;
        }

        .showtime-table tbody tr {
            background: white;
            transition: all 0.3s ease;
        }

        .showtime-table tbody tr:hover {
            background: #f8f9fa;
            transform: scale(1.01);
        }

        .showtime-table td {
            padding: 12px;
            border-bottom: 1px solid #e9ecef;
            color: var(--cinema-primary);
            font-size: 0.9rem;
        }

        .showtime-table tbody tr:last-child td {
            border-bottom: none;
        }

        .select-link {
            display: inline-block;
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            padding: 6px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.85rem;
            transition: all 0.3s ease;
        }

        .select-link:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(233, 69, 96, 0.4);
        }

        .return-section {
            text-align: center;
        }

        .return-btn {
            display: inline-block;
            background: rgba(255, 255, 255, 0.95);
            color: var(--cinema-primary);
            padding: 10px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .return-btn:hover {
            background: white;
            color: var(--cinema-secondary);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 255, 255, 0.3);
        }

        @media (max-width: 768px) {
            .content-container {
                margin: 20px auto;
            }

            .banner-content {
                flex-direction: column;
                align-items: center;
                padding: 15px;
            }

            .banner-poster {
                width: 100%;
                max-width: 200px;
                height: 300px;
            }

            .page-title {
                font-size: 1.7rem;
                margin-bottom: 15px;
            }

            .banner-title {
                font-size: 1.3rem;
                text-align: center;
            }

            .banner-meta {
                justify-content: center;
            }

            .showtime-table {
                font-size: 0.8rem;
            }

            .showtime-table th,
            .showtime-table td {
                padding: 10px 6px;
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
    <h1 class="page-title">Select Showtime</h1>

    <!-- Movie Banner -->
    <div class="movie-banner">
        <div class="banner-content">
            <div class="banner-poster">
                <img
                        src="${pageContext.request.contextPath}/${selectedMovie.poster}"
                        alt="${selectedMovie.title}"
                        onerror="this.src='/img/movies/no-poster-available.jpg';"
                />
            </div>
            <div class="banner-details">
                <h2 class="banner-title">${selectedMovie.title}</h2>
                <div class="banner-meta">
                    <div class="meta-item">
                        <span class="meta-label">Genre:</span>
                        <span class="meta-value">${selectedMovie.genre}</span>
                    </div>
                    <div class="meta-item">
                        <span class="meta-label">Director:</span>
                        <span class="meta-value">${selectedMovie.director}</span>
                    </div>
                    <div class="meta-item">
                        <span class="meta-label">Duration:</span>
                        <span class="meta-value">${selectedMovie.duration} mins</span>
                    </div>
                    <div class="meta-item">
                        <span class="meta-label">Rating:</span>
                        <span class="meta-value">${selectedMovie.rating}/10</span>
                    </div>
                </div>
                <div class="banner-description">
                    <strong>Description:</strong><br>
                    ${selectedMovie.description != null ? selectedMovie.description : 'No description available.'}
                </div>
            </div>
        </div>
    </div>

    <!-- Showtime Table -->
    <div class="showtime-section">
        <h3 class="section-title">Available Showtimes</h3>

        <table class="showtime-table">
            <thead>
            <tr>
                <th>Showtime</th>
                <th>Start Time</th>
                <th>Theater</th>
                <th>Date</th>
                <th>Room Type</th>
                <th>Available Seats</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <jsp:useBean id="listShowtime" scope="request" type="java.util.List"/>
            <c:forEach items="${listShowtime}" var="st">
                <tr>
                    <td>${st.startTime.hour}h-${st.endTime.hour}h</td>
                    <td>${st.startTime.hour}:00</td>
                    <td>${st.theater.name}</td>
                    <td>${st.startTime.toLocalDate()}</td>
                    <td>${st.theater.roomType}</td>
                    <td>${st.availableSeats}</td>
                    <td>
                        <c:url var="seatUrl" value="/seats">
                            <c:param name="showtimeId" value="${st.id}"/>
                        </c:url>
                        <a href="${seatUrl}" class="select-link">Select</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Return Button -->
    <div class="return-section">
        <a href="${pageContext.request.contextPath}/movies" class="return-btn">
            Back to Movies
        </a>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
