package com.eventmanagement.controller;

import com.eventmanagement.model.Booking;
import com.eventmanagement.model.Event;
import com.eventmanagement.model.Payment;
import com.eventmanagement.model.User;
import com.eventmanagement.service.BookingService;
import com.eventmanagement.service.EventService;
import com.eventmanagement.service.PaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/payment")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private BookingService bookingService;

    @Autowired
    private EventService eventService;

    @GetMapping("/process")
    public String paymentPage(@RequestParam int bookingId,
                              @RequestParam double amount,
                              HttpSession session,
                              Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Booking> bookingOpt = bookingService.getBookingById(bookingId);

        if (bookingOpt.isEmpty()) {
            return "redirect:/booking/history";
        }

        Booking booking = bookingOpt.get();

        // Ensure user can only pay for their own bookings
        if (booking.getUserId() != user.getId()) {
            return "redirect:/booking/history";
        }

        // Get event information
        Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());

        if (eventOpt.isEmpty()) {
            return "redirect:/booking/history";
        }

        Event event = eventOpt.get();

        // Set attributes for payment page
        model.addAttribute("booking", booking);
        model.addAttribute("event", event);
        model.addAttribute("amount", amount);

        return "payment/payment";
    }

    @PostMapping("/process")
    public String processPayment(@RequestParam int bookingId,
                                 @RequestParam double amount,
                                 @RequestParam String paymentMethod,
                                 HttpSession session,
                                 RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Booking> bookingOpt = bookingService.getBookingById(bookingId);

        if (bookingOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Booking not found");
            return "redirect:/booking/history";
        }

        Booking booking = bookingOpt.get();

        // Ensure user can only pay for their own bookings
        if (booking.getUserId() != user.getId()) {
            redirectAttributes.addFlashAttribute("error", "Not authorized");
            return "redirect:/booking/history";
        }

        // Process payment
        if (paymentService.processPayment(bookingId, amount, paymentMethod)) {
            return "redirect:/payment/confirmation?bookingId=" + bookingId + "&success=true";
        } else {
            redirectAttributes.addFlashAttribute("error", "Payment failed");
            return "redirect:/payment/process?bookingId=" + bookingId + "&amount=" + amount;
        }
    }

    @GetMapping("/confirmation")
    public String confirmationPage(@RequestParam int bookingId,
                                   HttpSession session,
                                   Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Booking> bookingOpt = bookingService.getBookingById(bookingId);

        if (bookingOpt.isEmpty()) {
            return "redirect:/booking/history";
        }

        Booking booking = bookingOpt.get();

        // Get event information
        Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());

        if (eventOpt.isEmpty()) {
            return "redirect:/booking/history";
        }

        Event event = eventOpt.get();

        // Set attributes for confirmation page
        model.addAttribute("booking", booking);
        model.addAttribute("event", event);

        // Get payment information if available
        paymentService.getPaymentByBookingId(bookingId).ifPresent(
                payment -> model.addAttribute("payment", payment)
        );

        return "payment/confirmation";
    }

    @GetMapping("/history")
    public String paymentHistory(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        // Get all payments for the user
        List<Payment> payments = paymentService.getAllPayments();
        model.addAttribute("payments", payments);

        // Get bookings for each payment
        for (Payment payment : payments) {
            Optional<Booking> bookingOpt = bookingService.getBookingById(payment.getBookingId());
            if (bookingOpt.isPresent()) {
                Booking booking = bookingOpt.get();
                // Use attribute name that doesn't require concatenation in JSP
                model.addAttribute("booking-" + payment.getId(), booking);

                // Also get event information if available
                Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());
                if (eventOpt.isPresent()) {
                    model.addAttribute("event-" + payment.getId(), eventOpt.get());
                }
            }
        }

        return "payment/history";
    }
}