package com.eventmanagement.controller;

import com.eventmanagement.model.Event;
import com.eventmanagement.model.Review;
import com.eventmanagement.model.User;
import com.eventmanagement.service.EventService;
import com.eventmanagement.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/event")
public class EventController {

    @Autowired
    private EventService eventService;

    @Autowired
    private ReviewService reviewService;

    @GetMapping("/list")
    public String listEvents(@RequestParam(required = false) String sortBy, Model model) {
        List<Event> events;

        if ("popularity".equals(sortBy)) {
            events = eventService.getEventsSortedByPopularity();
            model.addAttribute("sortBy", "popularity");
        } else {
            events = eventService.getEventsSortedByDate();
            model.addAttribute("sortBy", "date");
        }

        model.addAttribute("events", events);
        return "event/list";
    }

    @GetMapping("/details/{id}")
    public String eventDetails(@PathVariable int id, Model model) {
        Optional<Event> eventOpt = eventService.getEventById(id);

        if (eventOpt.isPresent()) {
            Event event = eventOpt.get();
            model.addAttribute("event", event);

            List<Review> reviews = reviewService.getReviewsByEvent(id);
            model.addAttribute("reviews", reviews);

            double avgRating = reviewService.getAverageRatingForEvent(id);
            model.addAttribute("avgRating", avgRating);

            return "event/details";
        }

        return "redirect:/event/list";
    }

    @GetMapping("/create")
    public String createEventPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        return "event/create";
    }

    @PostMapping("/create")
    public String createEvent(@ModelAttribute Event event,
                              @RequestParam String dateTime,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        try {
            LocalDateTime eventDateTime = LocalDateTime.parse(dateTime);
            event.setDate(eventDateTime);

            if (eventDateTime.isBefore(LocalDateTime.now())) {
                redirectAttributes.addFlashAttribute("error", "Event date must be in the future");
                return "redirect:/event/create";
            }

            event.setCreatorId(user.getId());
            event.setAvailableSeats(event.getTotalSeats());
            event.setPopularity(0);
            event.setApproved(true); // Auto-approve if created by admin

            if (eventService.createEvent(event)) {
                redirectAttributes.addFlashAttribute("success", "Event created successfully");
                return "redirect:/event/list";
            } else {
                redirectAttributes.addFlashAttribute("error", "Failed to create event");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Invalid date format or other error: " + e.getMessage());
        }

        return "redirect:/event/create";
    }

    @GetMapping("/edit/{id}")
    public String editEventPage(@PathVariable int id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        Optional<Event> eventOpt = eventService.getEventById(id);

        if (eventOpt.isPresent()) {
            model.addAttribute("event", eventOpt.get());
            return "event/edit";
        }

        return "redirect:/event/list";
    }

    @PostMapping("/update")
    public String updateEvent(@ModelAttribute Event event,
                              @RequestParam String dateTime,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        try {
            Optional<Event> existingEventOpt = eventService.getEventById(event.getId());

            if (existingEventOpt.isEmpty()) {
                redirectAttributes.addFlashAttribute("error", "Event not found");
                return "redirect:/event/list";
            }

            Event existingEvent = existingEventOpt.get();

            LocalDateTime eventDateTime = LocalDateTime.parse(dateTime);
            event.setDate(eventDateTime);

            if (eventDateTime.isBefore(LocalDateTime.now())) {
                redirectAttributes.addFlashAttribute("error", "Event date must be in the future");
                return "redirect:/event/edit/" + event.getId();
            }

            // Preserve values that shouldn't be changed
            event.setCreatorId(existingEvent.getCreatorId());
            event.setPopularity(existingEvent.getPopularity());
            event.setApproved(existingEvent.isApproved());

            if (eventService.updateEvent(event)) {
                redirectAttributes.addFlashAttribute("success", "Event updated successfully");
                return "redirect:/event/details/" + event.getId();
            } else {
                redirectAttributes.addFlashAttribute("error", "Failed to update event");
                return "redirect:/event/edit/" + event.getId();
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Invalid input or other error: " + e.getMessage());
            return "redirect:/event/edit/" + event.getId();
        }
    }

    @GetMapping("/delete/{id}")
    public String deleteEvent(@PathVariable int id,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        if (eventService.deleteEvent(id)) {
            redirectAttributes.addFlashAttribute("success", "Event deleted successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to delete event");
        }

        return "redirect:/event/list";
    }
    @PostMapping("")
    public String handleRootPost(HttpSession session, RedirectAttributes redirectAttributes) {
        // This catches any POST requests to /event
        redirectAttributes.addFlashAttribute("error", "Invalid form submission. Please use the create event form.");
        return "redirect:/event/create";
    }

    @PostMapping("/review")
    public String submitReview(@RequestParam int eventId,
                               @RequestParam int rating,
                               @RequestParam(required = false) String comment,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Review review = new Review();
        review.setUserId(user.getId());
        review.setEventId(eventId);
        review.setRating(rating);
        review.setComment(comment != null ? comment : "");
        review.setReviewDate(LocalDateTime.now());

        if (reviewService.createReview(review)) {
            redirectAttributes.addFlashAttribute("success", "Review submitted successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "You have already reviewed this event");
        }

        return "redirect:/event/details/" + eventId;
    }
}