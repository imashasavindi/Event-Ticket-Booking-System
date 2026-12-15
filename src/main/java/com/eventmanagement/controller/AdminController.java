package com.eventmanagement.controller;

import com.eventmanagement.model.Booking;
import com.eventmanagement.model.Event;
import com.eventmanagement.model.Payment;
import com.eventmanagement.model.Review;
import com.eventmanagement.model.User;
import com.eventmanagement.service.AdminService;
import com.eventmanagement.service.BookingService;
import com.eventmanagement.service.EventService;
import com.eventmanagement.service.PaymentService;
import com.eventmanagement.service.ReviewService;
import com.eventmanagement.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private AdminService adminService;

    @Autowired
    private UserService userService;

    @Autowired
    private EventService eventService;

    @Autowired
    private ReviewService reviewService;

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private BookingService bookingService;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        // Get pending events
        List<Event> pendingEvents = adminService.getPendingEvents();
        model.addAttribute("pendingEvents", pendingEvents);

        // Get recent reviews
        List<Review> allReviews = reviewService.getAllReviews();
        model.addAttribute("reviews", allReviews);

        // Get counts
        int userCount = adminService.getAllRegularUsers().size();
        int adminCount = adminService.getAllAdmins().size();
        int eventCount = eventService.getAllEvents().size();

        model.addAttribute("userCount", userCount);
        model.addAttribute("adminCount", adminCount);
        model.addAttribute("eventCount", eventCount);

        return "admin/dashboard";
    }

    @GetMapping("/users")
    public String userManagement(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        // Get regular users
        List<User> regularUsers = adminService.getAllRegularUsers();
        model.addAttribute("regularUsers", regularUsers);

        // Get admin users
        List<User> adminUsers = adminService.getAllAdmins();
        model.addAttribute("adminUsers", adminUsers);

        return "admin/users";
    }

    @GetMapping("/events")
    public String eventManagement(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        // Get pending events
        List<Event> pendingEvents = adminService.getPendingEvents();
        model.addAttribute("pendingEvents", pendingEvents);

        // Get approved events
        List<Event> approvedEvents = eventService.getAllApprovedEvents();
        model.addAttribute("approvedEvents", approvedEvents);

        return "admin/events";
    }

    @GetMapping("/payments")
    public String paymentManagement(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        // Get all payments
        List<Payment> payments = paymentService.getAllPayments();
        model.addAttribute("payments", payments);

        // Get bookings for each payment
        for (Payment payment : payments) {
            Optional<Booking> bookingOpt = bookingService.getBookingById(payment.getBookingId());
            if (bookingOpt.isPresent()) {
                Booking booking = bookingOpt.get();
                // Create attribute name that doesn't require concatenation in JSP
                model.addAttribute("booking-" + payment.getId(), booking);

                // Also get event information
                Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());
                if (eventOpt.isPresent()) {
                    model.addAttribute("event-" + payment.getId(), eventOpt.get());
                }
            }
        }

        return "admin/payments";
    }

    @GetMapping("/approve/{eventId}")
    public String approveEvent(@PathVariable int eventId,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        if (adminService.approveEvent(eventId)) {
            redirectAttributes.addFlashAttribute("success", "Event approved successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to approve event");
        }

        return "redirect:/admin/events";
    }

    @GetMapping("/reject/{eventId}")
    public String rejectEvent(@PathVariable int eventId,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        if (adminService.rejectEvent(eventId)) {
            redirectAttributes.addFlashAttribute("success", "Event rejected successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to reject event");
        }

        return "redirect:/admin/events";
    }

    @GetMapping("/deleteReview/{reviewId}")
    public String deleteReview(@PathVariable int reviewId,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        if (adminService.deleteReview(reviewId)) {
            redirectAttributes.addFlashAttribute("success", "Review deleted successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to delete review");
        }

        return "redirect:/admin/dashboard";
    }

    @GetMapping("/makeAdmin/{userId}")
    public String makeUserAdmin(@PathVariable int userId,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        if (adminService.makeUserAdmin(userId)) {
            redirectAttributes.addFlashAttribute("success", "User made admin successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to make user admin");
        }

        return "redirect:/admin/users";
    }

    @GetMapping("/removeAdmin/{userId}")
    public String removeAdminPrivilege(@PathVariable int userId,
                                       HttpSession session,
                                       RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        if (adminService.removeAdminPrivilege(userId)) {
            redirectAttributes.addFlashAttribute("success", "Admin privilege removed successfully");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to remove admin privilege");
        }

        return "redirect:/admin/users";
    }

    @GetMapping("/refundPayment/{paymentId}")
    public String refundPayment(@PathVariable int paymentId,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null || !user.isAdmin()) {
            return "redirect:/user/login";
        }

        Optional<Payment> paymentOpt = paymentService.getPaymentById(paymentId);
        if (paymentOpt.isPresent()) {
            Payment payment = paymentOpt.get();
            if ("COMPLETED".equals(payment.getStatus())) {
                // Process refund
                if (paymentService.refundPayment(payment.getBookingId())) {
                    redirectAttributes.addFlashAttribute("success", "Payment refunded successfully");
                } else {
                    redirectAttributes.addFlashAttribute("error", "Failed to refund payment");
                }
            } else {
                redirectAttributes.addFlashAttribute("error", "Payment cannot be refunded in its current status");
            }
        } else {
            redirectAttributes.addFlashAttribute("error", "Payment not found");
        }

        return "redirect:/admin/payments";
    }
}