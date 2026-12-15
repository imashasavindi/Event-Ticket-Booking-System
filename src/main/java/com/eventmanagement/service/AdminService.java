package com.eventmanagement.service;

import com.eventmanagement.model.Event;
import com.eventmanagement.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class AdminService {
    private final UserService userService;
    private final EventService eventService;
    private final BookingService bookingService;
    private final ReviewService reviewService;

    @Autowired
    public AdminService(UserService userService, EventService eventService,
                        BookingService bookingService, ReviewService reviewService) {
        this.userService = userService;
        this.eventService = eventService;
        this.bookingService = bookingService;
        this.reviewService = reviewService;
    }

    // User management methods
    public List<User> getAllUsers() {
        return userService.getAllUsers();
    }

    public List<User> getAllAdmins() {
        return userService.getAllUsers().stream()
                .filter(User::isAdmin)
                .collect(Collectors.toList());
    }

    public List<User> getAllRegularUsers() {
        return userService.getAllUsers().stream()
                .filter(user -> !user.isAdmin())
                .collect(Collectors.toList());
    }

    public boolean makeUserAdmin(int userId) {
        Optional<User> userOpt = userService.getUserById(userId);

        if (userOpt.isPresent()) {
            User user = userOpt.get();
            user.setAdmin(true);
            return userService.updateUser(user);
        }

        return false;
    }

    public boolean removeAdminPrivilege(int userId) {
        Optional<User> userOpt = userService.getUserById(userId);

        if (userOpt.isPresent()) {
            User user = userOpt.get();
            user.setAdmin(false);
            return userService.updateUser(user);
        }

        return false;
    }

    // Event management methods
    public List<Event> getPendingEvents() {
        return eventService.getAllEvents().stream()
                .filter(event -> !event.isApproved())
                .collect(Collectors.toList());
    }

    public boolean approveEvent(int eventId) {
        return eventService.approveEvent(eventId);
    }

    public boolean rejectEvent(int eventId) {
        return eventService.deleteEvent(eventId);
    }

    // Review management methods
    public boolean deleteReview(int reviewId) {
        return reviewService.adminDeleteReview(reviewId);
    }
}