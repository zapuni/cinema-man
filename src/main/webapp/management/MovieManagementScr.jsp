<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Management - Cinema</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background-color: #f8f9fa;
            min-height: 100vh;
        }
        
        .navbar {
            background-color: white !important;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }
        
        .navbar-brand {
            font-weight: 600;
            color: #333 !important;
        }
        
        .main-content {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px 40px;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: white;
            padding: 20px 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
        }
        
        .page-header h1 {
            color: #333;
            font-weight: 600;
            font-size: 1.6rem;
            margin: 0;
        }
        
        .table-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            padding: 20px;
            overflow-x: auto;
        }
        
        .table {
            margin: 0;
            font-size: 0.9rem;
        }
        
        .table thead th {
            background-color: #f8f9fa;
            color: #495057;
            font-weight: 600;
            border-bottom: 2px solid #dee2e6;
            padding: 12px;
            font-size: 0.85rem;
        }
        
        .table tbody td {
            padding: 12px;
            vertical-align: middle;
            color: #333;
        }
        
        .table tbody tr:hover {
            background-color: #f8f9fa;
        }
        
        .movie-poster-thumb {
            width: 60px;
            height: 90px;
            object-fit: cover;
            border-radius: 6px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.15);
        }
        
        .btn-action {
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s ease;
            border: none;
        }
        
        .btn-view {
            background-color: #d4edda;
            color: #155724;
        }
        
        .btn-view:hover {
            background-color: #c3e6cb;
            color: #155724;
        }
        
        .btn-edit {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .btn-edit:hover {
            background-color: #ffeeba;
            color: #856404;
        }
        
        .btn-delete {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .btn-delete:hover {
            background-color: #f5c6cb;
            color: #721c24;
        }
        
        .btn-add {
            background-color: #0d6efd;
            color: white;
            padding: 10px 24px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }
        
        .btn-add:hover {
            background-color: #0b5ed7;
            color: white;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(13, 110, 253, 0.3);
        }
        
        .btn-return {
            background-color: #6c757d;
            color: white;
            padding: 8px 20px;
            border-radius: 8px;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
            margin-top: 20px;
        }
        
        .btn-return:hover {
            background-color: #5c636a;
            color: white;
        }
        
        .badge-status {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 0.8rem;
            font-weight: 500;
        }
        
        .status-showing {
            background-color: #d4edda;
            color: #155724;
        }
        
        .status-coming {
            background-color: #cce5ff;
            color: #004085;
        }
        
        .status-ended {
            background-color: #e2e3e5;
            color: #383d41;
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/management/ManagementDashboardScr.jsp">
                Cinema Management
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">Movie Management</span>
                <a href="${pageContext.request.contextPath}/staff/logout" class="btn btn-outline-secondary btn-sm">
                    Logout
                </a>
            </div>
        </div>
    </nav>
    
    <!-- Main Content -->
    <div class="main-content">
        <div class="page-header">
            <h1>Movie List</h1>
            <a href="${pageContext.request.contextPath}/movie?action=addForm" class="btn-add">+ Add Movie</a>
        </div>
        
        <div class="table-container">
            <table class="table">
                <thead>
                    <tr>
                        <th style="width: 80px;">Poster</th>
                        <th style="width: 60px;">ID</th>
                        <th>Title</th>
                        <th style="width: 110px;">Genre</th>
                        <th style="width: 140px;">Director</th>
                        <th style="width: 110px;">Status</th>
                        <th style="width: 130px;">Release Date</th>
                        <th style="width: 230px; text-align: center;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${listMovie}" var="movie">
                        <tr>
                            <td>
                                <img 
                                    src="${pageContext.request.contextPath}${movie.poster}" 
                                    alt="${movie.title}"
                                    class="movie-poster-thumb"
                                    onerror="this.src='${pageContext.request.contextPath}/img/movies/no-poster-available.jpg'"
                                />
                            </td>
                            <td><c:out value="${movie.id}"/></td>
                            <td><strong><c:out value="${movie.title}"/></strong></td>
                            <td><c:out value="${movie.genre}"/></td>
                            <td><c:out value="${movie.director}"/></td>
                            <td>
                                <span class="badge-status ${movie.status == 'Now Showing' ? 'status-showing' : (movie.status == 'Coming Soon' ? 'status-coming' : 'status-ended')}">
                                    <c:out value="${movie.status}"/>
                                </span>
                            </td>
                            <td><c:out value="${movie.releaseDate}"/></td>
                            <td style="text-align: center;">
                                <a href="movie?action=view&id=${movie.id}" class="btn-action btn-view">View</a>
                                <a href="movie?action=edit&id=${movie.id}" class="btn-action btn-edit">Edit</a>
                                <a href="movie?action=delete&id=${movie.id}" class="btn-action btn-delete" onclick="return confirm('Are you sure you want to delete this movie?');">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        
        <a href="${pageContext.request.contextPath}/management/ManagementDashboardScr.jsp" class="btn-return">
            Back to Dashboard
        </a>
    </div>
    
    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>