package com.eventmanagement.dao;

import com.eventmanagement.model.Review;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class ReviewDao {
    private final FileDao<Review> fileDao;

    public ReviewDao(String filePath) {
        this.fileDao = new FileDao<>(filePath, Review::fromString);
    }

    public List<Review> findAll() {
        return fileDao.findAll();
    }

    public Optional<Review> findById(int id) {
        return findAll().stream()
                .filter(review -> review.getId() == id)
                .findFirst();
    }

    public List<Review> findByEventId(int eventId) {
        return findAll().stream()
                .filter(review -> review.getEventId() == eventId)
                .collect(Collectors.toList());
    }

    public List<Review> findByUserId(int userId) {
        return findAll().stream()
                .filter(review -> review.getUserId() == userId)
                .collect(Collectors.toList());
    }

    public Optional<Review> findByUserAndEvent(int userId, int eventId) {
        return findAll().stream()
                .filter(review -> review.getUserId() == userId && review.getEventId() == eventId)
                .findFirst();
    }

    public double getAverageRatingForEvent(int eventId) {
        List<Review> eventReviews = findByEventId(eventId);
        if (eventReviews.isEmpty()) {
            return 0;
        }

        return eventReviews.stream()
                .mapToInt(Review::getRating)
                .average()
                .orElse(0);
    }

    public boolean save(Review review) {
        // If review doesn't exist, create new review
        if (findById(review.getId()).isEmpty()) {
            fileDao.save(review);
            return true;
        }
        return false;
    }

    public boolean update(Review updatedReview) {
        List<Review> reviews = findAll();
        boolean updated = false;

        for (int i = 0; i < reviews.size(); i++) {
            if (reviews.get(i).getId() == updatedReview.getId()) {
                reviews.set(i, updatedReview);
                updated = true;
                break;
            }
        }

        if (updated) {
            fileDao.update(reviews);
        }
        return updated;
    }

    public boolean delete(int id) {
        List<Review> reviews = findAll();
        boolean removed = reviews.removeIf(review -> review.getId() == id);

        if (removed) {
            fileDao.delete(reviews);
        }
        return removed;
    }

    public int getNextId() {
        List<Review> reviews = findAll();
        return reviews.isEmpty() ? 1 : reviews.stream().mapToInt(Review::getId).max().getAsInt() + 1;
    }
}