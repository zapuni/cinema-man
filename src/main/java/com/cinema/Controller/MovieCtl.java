package com.cinema.Controller;

import com.cinema.DAO.MovieDAO;
import com.cinema.Model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;

@WebServlet(name = "MovieCtl", urlPatterns = {"/movie", "/movies"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,        // 10MB
    maxRequestSize = 1024 * 1024 * 50      // 50MB
)
public class MovieCtl extends HttpServlet {
    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        String action = req.getParameter("action");
        
        // Customer path: /movies -> Show only NOW SHOWING movies
        if ("/movies".equals(path)) {
            List<Movie> list = movieDAO.getNowShowingMovies();
            req.setAttribute("listMovie", list);
            // Lưu listMovie vào Session để sử dụng cho các màn hình sau
            req.getSession().setAttribute("listMovie", list);
            req.getRequestDispatcher("/customer/MovieListScr.jsp").forward(req, resp);
        }
        // Management path: /movie
        else if ("/movie".equals(path)) {
            if ("addForm".equals(action)) {
                // Show add movie form
                req.getRequestDispatcher("/management/AddMovieScr.jsp").forward(req, resp);
            } else {
                // Show ALL movies for management
                List<Movie> list = movieDAO.getAllMovies();
                // Sort by ID ascending
                list.sort(Comparator.comparingInt(Movie::getId));
                req.setAttribute("listMovie", list);
                req.getRequestDispatcher("/management/MovieManagementScr.jsp").forward(req, resp);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String title = req.getParameter("title");
            String genre = req.getParameter("genre");
            int duration = Integer.parseInt(req.getParameter("duration"));
            String rating = req.getParameter("rating");
            String director = req.getParameter("director");
            String actors = req.getParameter("actors");
            LocalDateTime releaseDate = LocalDateTime.parse(req.getParameter("releaseDate"));
            String ageLimit = req.getParameter("ageLimit");
            String status = req.getParameter("status");
            String description = req.getParameter("description");

            if (description.length() > 255) {
                description = description.substring(0, 255);
            }
            
            String posterPath = req.getParameter("poster");
            Part filePart = req.getPart("posterFile");
            
            if (filePart != null && filePart.getSize() > 0) {
                // Get the upload directory path: webapp/img/movies/
                String appPath = getServletContext().getRealPath("");
                String uploadDir = appPath + File.separator + "img" + File.separator + "movies";
                
                File uploadPath = new File(uploadDir);
                if (!uploadPath.exists()) {
                    uploadPath.mkdirs();
                }
                
                String fileName = posterPath.substring(posterPath.lastIndexOf('/') + 1);
                String filePath = uploadDir + File.separator + fileName;
                
                filePart.write(filePath);
            }
            
            Movie m = new Movie();
            m.setTitle(title);
            m.setGenre(genre);
            m.setDuration(duration);
            m.setRating(rating);
            m.setDirector(director);
            m.setActors(actors);
            m.setReleaseDate(releaseDate);
            m.setAgeLimit(ageLimit);
            m.setPoster(posterPath);
            m.setStatus(status);
            m.setDescription(description);
            
            boolean ok = movieDAO.saveMovie(m);
            if (ok) {
                resp.sendRedirect(req.getContextPath() + "/movie");
            } else {
                req.setAttribute("error", "Cannot save movie");
                req.getRequestDispatcher("/management/AddMovieScr.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error: " + e.getMessage());
            req.getRequestDispatcher("/management/AddMovieScr.jsp").forward(req, resp);
        }
    }
}


