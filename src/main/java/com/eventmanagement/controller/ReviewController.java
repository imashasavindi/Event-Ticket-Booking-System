package com.eventmanagement.controller;

import com.eventmanagement.model.Review;
import com.eventmanagement.model.User;
import com.eventmanagement.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.Optional;

@Controller
@RequestMapping("/review")
public class ReviewController {

    @Autowired
    private ReviewService reviewService;

    @GetMapping("/edit/{id}")
    public String editReview(@PathVariable int id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Review> reviewOpt = reviewService.getReviewById(id);

        if (reviewOpt.isPresent()) {
            Review review = reviewOpt.get();

            // Check if user is authorized to edit this review
            if (review.getUserId() != user.getId() && !user.isAdmin()) {
                return "redirect:/event/details/" + review.getEventId();
            }

            model.addAttribute("review", review);
            return "review/edit";
        }

        return "redirect:/event/list";
    }

    @PostMapping("/update")
    public String updateReview(@RequestParam int reviewId,
                               @RequestParam int rating,
                               @RequestParam(required = false) String comment,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Review> reviewOpt = reviewService.getReviewById(reviewId);

        if (reviewOpt.isPresent()) {
            Review review = reviewOpt.get();
            int eventId = review.getEventId();

            // Check if user is authorized to edit this review
            if (review.getUserId() != user.getId() && !user.isAdmin()) {
                return "redirect:/event/details/" + eventId;
            }

            // Update review
            review.setRating(rating);
            review.setComment(comment != null ? comment : "");
            review.setReviewDate(LocalDateTime.now());

            if (reviewService.updateReview(review)) {
                redirectAttributes.addFlashAttribute("success", "Review updated successfully");
            } else {
                redirectAttributes.addFlashAttribute("error", "Failed to update review");
            }

            return "redirect:/event/details/" + eventId;
        }

        return "redirect:/event/list";
    }

    @GetMapping("/delete/{id}")
    public String deleteReview(@PathVariable int id,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Review> reviewOpt = reviewService.getReviewById(id);

        if (reviewOpt.isPresent()) {
            Review review = reviewOpt.get();
            int eventId = review.getEventId();

            // Check if user is authorized to delete this review
            if (review.getUserId() == user.getId() || user.isAdmin()) {
                boolean success = user.isAdmin()
                        ? reviewService.adminDeleteReview(id)
                        : reviewService.deleteReview(id, user.getId());

                if (success) {
                    redirectAttributes.addFlashAttribute("success", "Review deleted successfully");
                } else {
                    redirectAttributes.addFlashAttribute("error", "Failed to delete review");
                }
            } else {
                redirectAttributes.addFlashAttribute("error", "Not authorized to delete this review");
            }

            return "redirect:/event/details/" + eventId;
        }

        return "redirect:/event/list";
    }
}