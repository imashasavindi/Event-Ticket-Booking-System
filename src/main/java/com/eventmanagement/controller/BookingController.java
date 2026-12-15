package com.eventmanagement.controller;

import com.eventmanagement.model.Booking;
import com.eventmanagement.model.Event;
import com.eventmanagement.model.User;
import com.eventmanagement.service.BookingService;
import com.eventmanagement.service.EventService;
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
@RequestMapping("/booking")
public class BookingController {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private EventService eventService;

    @GetMapping("/history")
    public String bookingHistory(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        List<Booking> bookings = bookingService.getBookingsByUser(user.getId());
        model.addAttribute("bookings", bookings);

        // Add events information
        for (Booking booking : bookings) {
            Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());
            eventOpt.ifPresent(event -> model.addAttribute("event-" + booking.getId(), event));
        }

        return "booking/history";
    }

    @GetMapping("/book/{eventId}")
    public String bookingPage(@PathVariable int eventId, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Event> eventOpt = eventService.getEventById(eventId);

        if (eventOpt.isPresent()) {
            Event event = eventOpt.get();

            // Check if event is still available
            if (event.getDate().isBefore(LocalDateTime.now())) {
                return "redirect:/event/list?error=pastEvent";
            }

            if (!event.hasAvailableSeats()) {
                return "redirect:/event/details/" + eventId + "?error=soldOut";
            }

            model.addAttribute("event", event);
            return "booking/book";
        }

        return "redirect:/event/list";
    }

    @PostMapping("/create")
    public String createBooking(@RequestParam int eventId,
                                @RequestParam int tickets,
                                @RequestParam(required = false) String seatNumbers,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        if (tickets <= 0) {
            redirectAttributes.addFlashAttribute("error", "Invalid number of tickets");
            return "redirect:/booking/book/" + eventId;
        }

        Optional<Event> eventOpt = eventService.getEventById(eventId);

        if (eventOpt.isEmpty()) {
            return "redirect:/event/list";
        }

        Event event = eventOpt.get();

        // Check if event is still available
        if (event.getDate().isBefore(LocalDateTime.now())) {
            redirectAttributes.addFlashAttribute("error", "Event has already occurred");
            return "redirect:/event/list";
        }

        // Check if enough seats are available
        if (event.getAvailableSeats() < tickets) {
            redirectAttributes.addFlashAttribute("error", "Not enough seats available");
            return "redirect:/booking/book/" + eventId;
        }

        // Create booking
        Booking booking = new Booking();
        booking.setUserId(user.getId());
        booking.setEventId(eventId);
        booking.setNumberOfTickets(tickets);
        booking.setSeatNumbers(seatNumbers != null ? seatNumbers : "Not assigned");
        booking.setBookingTime(LocalDateTime.now());
        booking.setCancelled(false);

        if (bookingService.createBooking(booking)) {
            // Redirect to payment
            double totalAmount = event.getTicketPrice() * tickets;
            session.setAttribute("bookingId", booking.getId());
            session.setAttribute("totalAmount", totalAmount);
            return "redirect:/payment/process?bookingId=" + booking.getId() + "&amount=" + totalAmount;
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to create booking");
            return "redirect:/booking/book/" + eventId;
        }
    }

    @GetMapping("/cancel/{id}")
    public String cancelBooking(@PathVariable int id, HttpSession session, RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/user/login";
        }

        Optional<Booking> bookingOpt = bookingService.getBookingById(id);

        if (bookingOpt.isPresent()) {
            Booking booking = bookingOpt.get();

            // Ensure user can only cancel their own bookings
            if (booking.getUserId() != user.getId() && !user.isAdmin()) {
                redirectAttributes.addFlashAttribute("error", "Not authorized to cancel this booking");
                return "redirect:/booking/history";
            }

            if (bookingService.cancelBooking(id)) {
                redirectAttributes.addFlashAttribute("success", "Booking cancelled successfully");
            } else {
                redirectAttributes.addFlashAttribute("error", "Failed to cancel booking");
            }
        } else {
            redirectAttributes.addFlashAttribute("error", "Booking not found");
        }

        return "redirect:/booking/history";
    }
}