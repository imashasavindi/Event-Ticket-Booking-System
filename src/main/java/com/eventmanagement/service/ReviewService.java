package com.eventmanagement.service;

import com.eventmanagement.dao.ReviewDao;
import com.eventmanagement.model.Review;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class ReviewService {
    private final ReviewDao reviewDao;

    @Autowired
    public ReviewService(@Qualifier("dataPath") String dataPath) {
        this.reviewDao = new ReviewDao(dataPath + "/reviews.txt");
    }

    public List<Review> getAllReviews() {
        return reviewDao.findAll();
    }

    public List<Review> getReviewsByEvent(int eventId) {
        return reviewDao.findByEventId(eventId);
    }

    public List<Review> getReviewsByUser(int userId) {
        return reviewDao.findByUserId(userId);
    }

    public Optional<Review> getReviewById(int id) {
        return reviewDao.findById(id);
    }

    public double getAverageRatingForEvent(int eventId) {
        return reviewDao.getAverageRatingForEvent(eventId);
    }

    public boolean createReview(Review review) {
        // Check if user has already reviewed this event
        Optional<Review> existingReview = reviewDao.findByUserAndEvent(review.getUserId(), review.getEventId());
        if (existingReview.isPresent()) {
            return false;
        }

        // Set review ID and date
        review.setId(reviewDao.getNextId());
        review.setReviewDate(LocalDateTime.now());

        // Ensure rating is valid (1-5)
        if (review.getRating() < 1 || review.getRating() > 5) {
            review.setRating(Math.max(1, Math.min(5, review.getRating())));
        }

        return reviewDao.save(review);
    }

    public boolean updateReview(Review updatedReview) {
        Optional<Review> existingReviewOpt = reviewDao.findById(updatedReview.getId());

        if (existingReviewOpt.isPresent()) {
            Review existingReview = existingReviewOpt.get();

            // Ensure user can only update their own review
            if (existingReview.getUserId() != updatedReview.getUserId()) {
                return false;
            }

            // Ensure event ID can't be changed
            updatedReview.setEventId(existingReview.getEventId());

            // Ensure rating is valid (1-5)
            if (updatedReview.getRating() < 1 || updatedReview.getRating() > 5) {
                updatedReview.setRating(Math.max(1, Math.min(5, updatedReview.getRating())));
            }

            // Update the review date
            updatedReview.setReviewDate(LocalDateTime.now());

            return reviewDao.update(updatedReview);
        }

        return false;
    }

    public boolean deleteReview(int reviewId, int userId) {
        Optional<Review> reviewOpt = reviewDao.findById(reviewId);

        if (reviewOpt.isPresent()) {
            Review review = reviewOpt.get();

            // Ensure user can only delete their own review
            if (review.getUserId() == userId) {
                return reviewDao.delete(reviewId);
            }
        }

        return false;
    }

    // Admin can delete any review
    public boolean adminDeleteReview(int reviewId) {
        return reviewDao.delete(reviewId);
    }
}