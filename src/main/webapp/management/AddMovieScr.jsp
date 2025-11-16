<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Movie - Cinema Management</title>
    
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
            max-width: 900px;
            margin: 30px auto;
            padding: 0 20px 40px;
        }
        
        .form-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            padding: 30px;
        }
        
        .form-header {
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f1f3f5;
        }
        
        .form-header h1 {
            color: #333;
            font-weight: 600;
            font-size: 1.6rem;
            margin-bottom: 6px;
        }
        
        .form-header p {
            color: #6c757d;
            margin: 0;
            font-size: 0.95rem;
        }
        
        .form-label {
            font-weight: 500;
            color: #495057;
            margin-bottom: 8px;
            font-size: 0.9rem;
        }
        
        .form-control, .form-select {
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 0.9rem;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.15);
        }
        
        textarea.form-control {
            min-height: 80px;
        }
        
        .form-actions {
            display: flex;
            gap: 12px;
            justify-content: flex-end;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 2px solid #f1f3f5;
        }
        
        .btn-save {
            background-color: #0d6efd;
            color: white;
            padding: 10px 28px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-save:hover {
            background-color: #0b5ed7;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(13, 110, 253, 0.3);
        }
        
        .btn-cancel {
            background-color: #6c757d;
            color: white;
            padding: 10px 28px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-block;
        }
        
        .btn-cancel:hover {
            background-color: #5c636a;
            color: white;
        }
        
        .poster-preview {
            margin-top: 15px;
            display: none;
        }
        
        .poster-preview img {
            max-width: 200px;
            max-height: 300px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }
        
        .file-upload-label {
            display: inline-block;
            padding: 10px 20px;
            background-color: #e9ecef;
            border: 2px dashed #adb5bd;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            width: 100%;
        }
        
        .file-upload-label:hover {
            background-color: #dee2e6;
            border-color: #6c757d;
        }
        
        .file-upload-label.has-file {
            background-color: #d4edda;
            border-color: #28a745;
            color: #155724;
        }
        
        input[type="file"] {
            display: none;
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
                <span class="navbar-text me-3">Add Movie</span>
                <a href="${pageContext.request.contextPath}/staff/logout" class="btn btn-outline-secondary btn-sm">
                    Logout
                </a>
            </div>
        </div>
    </nav>
    
    <!-- Main Content -->
    <div class="main-content">
        <div class="form-card">
            <div class="form-header">
                <h1>Add New Movie</h1>
                <p>Fill in the movie information below</p>
            </div>
            
            <form method="post" action="${pageContext.request.contextPath}/movie" enctype="multipart/form-data">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="title" class="form-label">Title *</label>
                        <input type="text" class="form-control" id="title" name="title" required>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="genre" class="form-label">Genre *</label>
                        <select class="form-select" id="genre" name="genre" required>
                            <option value="">-- Select Genre --</option>
                            <option value="Action">Action</option>
                            <option value="Adventure">Adventure</option>
                            <option value="Comedy">Comedy</option>
                            <option value="Drama">Drama</option>
                            <option value="Fantasy">Fantasy</option>
                            <option value="Horror">Horror</option>
                            <option value="Sci-Fi">Sci-Fi</option>
                        </select>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="director" class="form-label">Director *</label>
                        <input type="text" class="form-control" id="director" name="director" required>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="actors" class="form-label">Actors</label>
                        <input type="text" class="form-control" id="actors" name="actors" placeholder="e.g., Tom Cruise, Emma Watson">
                    </div>
                    
                    <div class="col-md-4">
                        <label for="duration" class="form-label">Duration (mins) *</label>
                        <input type="number" class="form-control" id="duration" name="duration" placeholder="120" required min="0">
                    </div>
                    
                    <div class="col-md-4">
                        <label for="rating" class="form-label">Rating *</label>
                        <select class="form-select" id="rating" name="rating" required>
                            <option value="">-- Select --</option>
                            <option value="1">1</option>
                            <option value="2">2</option>
                            <option value="3">3</option>
                            <option value="4">4</option>
                            <option value="5">5</option>
                            <option value="6">6</option>
                            <option value="7">7</option>
                            <option value="8">8</option>
                            <option value="9">9</option>
                            <option value="10">10</option>
                        </select>
                    </div>
                    
                    <div class="col-md-4">
                        <label for="ageLimit" class="form-label">Age Limit *</label>
                        <select class="form-select" id="ageLimit" name="ageLimit" required>
                            <option value="">-- Select --</option>
                            <option value="P">P</option>
                            <option value="13+">13+</option>
                            <option value="16+">16+</option>
                            <option value="18+">18+</option>
                        </select>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="releaseDate" class="form-label">Release Date *</label>
                        <input type="datetime-local" class="form-control" id="releaseDate" name="releaseDate" required>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="status" class="form-label">Status *</label>
                        <select class="form-select" id="status" name="status" required>
                            <option value="">-- Select Status --</option>
                            <option value="Now Showing">Now Showing</option>
                            <option value="Coming Soon">Coming Soon</option>
                            <option value="Ended">Ended</option>
                        </select>
                    </div>
                    
                    <div class="col-12">
                        <label class="form-label">Movie Poster</label>
                        <label for="posterFile" class="file-upload-label" id="fileLabel">
                            <span id="fileText">Click to select poster image</span>
                        </label>
                        <input type="file" id="posterFile" name="posterFile" accept="image/*" onchange="handleFileSelect(event)">
                        <input type="hidden" id="poster" name="poster" value="">
                        <div class="poster-preview" id="previewContainer">
                            <img id="posterPreview" src="" alt="Poster Preview">
                        </div>
                        <small class="form-text text-muted">Image will be saved to: /img/movies/[movie-name].jpg</small>
                    </div>
                    
                    <div class="col-12">
                        <label for="description" class="form-label">Description</label>
                        <textarea class="form-control" id="description" name="description" rows="3" placeholder="Enter movie description..." maxlength="255"></textarea>
                    </div>
                </div>
                
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/movie?action=list&context=management" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-save">Save Movie</button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function handleFileSelect(event) {
            const file = event.target.files[0];
            const fileLabel = document.getElementById('fileLabel');
            const fileText = document.getElementById('fileText');
            const previewContainer = document.getElementById('previewContainer');
            const posterPreview = document.getElementById('posterPreview');
            const titleInput = document.getElementById('title');
            const posterInput = document.getElementById('poster');
            
            if (file) {
                // Show file name
                fileText.textContent = file.name;
                fileLabel.classList.add('has-file');
                
                // Show preview
                const reader = new FileReader();
                reader.onload = function(e) {
                    posterPreview.src = e.target.result;
                    previewContainer.style.display = 'block';
                };
                reader.readAsDataURL(file);
                
                // Set poster path based on title
                const updatePosterPath = function() {
                    const title = titleInput.value.trim();
                    if (title) {
                        // Create filename from title (remove special chars, replace spaces with hyphens)
                        const filename = title.toLowerCase()
                            .replace(/[^a-z0-9\s-]/g, '')
                            .replace(/\s+/g, '-')
                            .replace(/-+/g, '-');
                        const extension = file.name.split('.').pop();
                        posterInput.value = '/img/movies/' + filename + '.' + extension;
                    }
                };
                
                // Update path when title changes
                titleInput.addEventListener('input', updatePosterPath);
                updatePosterPath();
            } else {
                fileText.textContent = 'Click to select poster image';
                fileLabel.classList.remove('has-file');
                previewContainer.style.display = 'none';
                posterInput.value = '';
            }
        }
    </script>
</body>
</html>