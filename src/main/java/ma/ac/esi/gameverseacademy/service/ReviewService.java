package ma.ac.esi.gameverseacademy.service;

import ma.ac.esi.gameverseacademy.model.Review;
import ma.ac.esi.gameverseacademy.repository.ReviewRepository;

import java.util.List;

public class ReviewService {
    private final ReviewRepository reviewRepository;

    public ReviewService() {
        this.reviewRepository = new ReviewRepository();
    }

    public boolean addReview(Review review) {
        if (review.getRating() < 1 || review.getRating() > 5) {
            return false;
        }

        if (review.getComment() == null || review.getComment().trim().isEmpty()) {
            return false;
        }

        return reviewRepository.insertReview(review);
    }

    public List<Review> getReviewsByModId(int modId) {
        return reviewRepository.getReviewsByModId(modId);
    }

    public Review getReviewById(int id) {
        return reviewRepository.getReviewById(id);
    }

    public boolean updateReview(Review review) {
        if (review.getRating() < 1 || review.getRating() > 5) {
            return false;
        }

        if (review.getComment() == null || review.getComment().trim().isEmpty()) {
            return false;
        }

        return reviewRepository.updateReview(review);
    }

    public boolean deleteReview(int id) {
        return reviewRepository.deleteReview(id);
    }
}