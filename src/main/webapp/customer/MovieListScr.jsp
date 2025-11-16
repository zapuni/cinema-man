<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:useBean id="customer" scope="session" type="com.cinema.Model.Customer"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Movie - Cinema Portal</title>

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
        .page-header {
            text-align: center;
            color: white;
            margin: 25px 0 20px;
        }

        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 6px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
        }

        .page-header p {
            font-size: 1rem;
            opacity: 0.9;
        }

        .movies-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px 40px;
        }

        .movie-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
            transition: all 0.3s ease;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .movie-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 32px rgba(233, 69, 96, 0.3);
        }

        .movie-poster {
            width: 100%;
            height: 320px;
            object-fit: cover;
            background: #e9ecef;
        }

        .movie-body {
            padding: 16px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .movie-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--cinema-primary);
            margin-bottom: 10px;
            line-height: 1.3;
        }

        .movie-info {
            flex-grow: 1;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 6px 0;
            border-bottom: 1px solid #f0f0f0;
            font-size: 0.85rem;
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
        }

        .badge-rating {
            background: linear-gradient(135deg, #ffd700 0%, #ffed4e 100%);
            color: var(--cinema-primary);
            padding: 4px 12px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 0.85rem;
        }

        .select-btn {
            width: 100%;
            background: linear-gradient(135deg, var(--cinema-secondary) 0%, #d63447 100%);
            color: white;
            border: none;
            padding: 10px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.95rem;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s ease;
            margin-top: 12px;
        }

        .select-btn:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(233, 69, 96, 0.4);
        }

        .return-section {
            text-align: center;
            margin-top: 30px;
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

        .no-movies {
            text-align: center;
            color: white;
            font-size: 1.2rem;
            padding: 60px 20px;
        }

        @media (max-width: 768px) {
            .page-header {
                margin: 20px 0 15px;
            }

            .page-header h1 {
                font-size: 1.7rem;
            }

            .movie-poster {
                height: 280px;
            }

            .movie-title {
                font-size: 1.1rem;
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

<div class="movies-container">
    <!-- Page Header -->
    <div class="page-header">
        <h1>Now Showing</h1>
        <p>Select a movie to view available showtimes</p>
    </div>

    <!-- Movie Grid -->
    <jsp:useBean id="listMovie" scope="request" type="java.util.List"/>

    <c:choose>
        <c:when test="${not empty listMovie}">
            <div class="row g-4">
                <c:forEach items="${listMovie}" var="movie">
                    <div class="col-lg-4 col-md-6">
                        <div class="movie-card">
                            <!-- Movie Poster -->
                            <img
                                    src="${pageContext.request.contextPath}${movie.poster}"
                                    alt="${movie.title}"
                                    class="movie-poster"
                                    onerror="this.src='/img/movies/no-poster-available.jpg'"
                            />

                            <!-- Movie Details -->
                            <div class="movie-body">
                                <h3 class="movie-title">${movie.title}</h3>

                                <div class="movie-info">
                                    <div class="info-row">
                                        <span class="info-label">Genre</span>
                                        <span class="info-value">${movie.genre}</span>
                                    </div>
                                    <div class="info-row">
                                        <span class="info-label">Director</span>
                                        <span class="info-value">${movie.director}</span>
                                    </div>
                                    <div class="info-row">
                                        <span class="info-label">Duration</span>
                                        <span class="info-value">${movie.duration} mins</span>
                                    </div>
                                    <div class="info-row">
                                        <span class="info-label">Age Limit</span>
                                        <span class="info-value">${movie.ageLimit}</span>
                                    </div>
                                    <div class="info-row">
                                        <span class="info-label">Rating</span>
                                        <span class="badge-rating">${movie.rating}/10</span>
                                    </div>
                                </div>

                                <!-- Select Button -->
                                <c:url var="stUrl" value="/showtimes">
                                    <c:param name="movieId" value="${movie.id}"/>
                                    <c:param name="title" value="${movie.title}"/>
                                    <c:param name="genre" value="${movie.genre}"/>
                                    <c:param name="director" value="${movie.director}"/>
                                    <c:param name="duration" value="${movie.duration}"/>
                                </c:url>
                                <a href="${stUrl}" class="select-btn">
                                    Select
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="no-movies">
                <p>No movies currently showing. Please check back later.</p>
            </div>
        </c:otherwise>
    </c:choose>

    <!-- Return Button -->
    <div class="return-section">
        <a href="${pageContext.request.contextPath}/customer/home" class="return-btn">
            Return to Home
        </a>
    </div>
</div>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
