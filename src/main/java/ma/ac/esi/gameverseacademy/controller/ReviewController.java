package ma.ac.esi.gameverseacademy.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.ac.esi.gameverseacademy.model.Review;
import ma.ac.esi.gameverseacademy.model.User;
import ma.ac.esi.gameverseacademy.service.ReviewService;
import ma.ac.esi.gameverseacademy.util.AuthentificationUtil;

import java.io.IOException;
import java.util.List;

@WebServlet("/reviews")
public class ReviewController extends HttpServlet {

    private final ReviewService reviewService = new ReviewService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!AuthentificationUtil.isAuthenticated(request)) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String action = request.getParameter("action");
        String modIdParam = request.getParameter("modId");

        if ("edit".equals(action)) {
            String reviewIdParam = request.getParameter("id");
            if (reviewIdParam != null) {
                int reviewId = Integer.parseInt(reviewIdParam);
                Review reviewToEdit = reviewService.getReviewById(reviewId);
                request.setAttribute("reviewToEdit", reviewToEdit);
            }
        }

        if (modIdParam == null || modIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/mods");
            return;
        }

        int modId = Integer.parseInt(modIdParam);
        List<Review> reviews = reviewService.getReviewsByModId(modId);

        request.setAttribute("modId", modId);
        request.setAttribute("reviews", reviews);

        request.getRequestDispatcher("/reviews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!AuthentificationUtil.isAuthenticated(request)) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String action = request.getParameter("action");
        int modId = Integer.parseInt(request.getParameter("modId"));

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if ("delete".equals(action)) {
            int reviewId = Integer.parseInt(request.getParameter("id"));
            reviewService.deleteReview(reviewId);
            response.sendRedirect(request.getContextPath() + "/reviews?modId=" + modId);
            return;
        }

        if ("update".equals(action)) {
            int reviewId = Integer.parseInt(request.getParameter("id"));
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");

            Review review = new Review();
            review.setId(reviewId);
            review.setModId(modId);
            review.setUsername(user.getEmail());
            review.setRating(rating);
            review.setComment(comment);

            reviewService.updateReview(review);
            response.sendRedirect(request.getContextPath() + "/reviews?modId=" + modId);
            return;
        }

        int rating = Integer.parseInt(request.getParameter("rating"));
        String comment = request.getParameter("comment");

        Review review = new Review();
        review.setModId(modId);
        review.setUsername(user.getEmail());
        review.setRating(rating);
        review.setComment(comment);

        reviewService.addReview(review);

        response.sendRedirect(request.getContextPath() + "/reviews?modId=" + modId);
    }
}