//package com.eventmanagement.service;
//
//import com.eventmanagement.dao.BookingDao;
//import com.eventmanagement.model.Booking;
//import com.eventmanagement.model.Event;
//import com.eventmanagement.util.TicketQueue;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.beans.factory.annotation.Qualifier;
//import org.springframework.stereotype.Service;
//
//import java.time.LocalDateTime;
//import java.util.List;
//import java.util.Optional;
//
//@Service
//public class BookingService {
//    private final BookingDao bookingDao;
//    private final EventService eventService;
//    private final PaymentService paymentService;
//
//    @Autowired
//    public BookingService(@Qualifier("dataPath") String dataPath,
//                          EventService eventService,
//                          PaymentService paymentService) {
//        this.bookingDao = new BookingDao(dataPath + "/bookings.txt");
//        this.eventService = eventService;
//        this.paymentService = paymentService;
//    }
//
//    public List<Booking> getAllBookings() {
//        return bookingDao.findAll();
//    }
//
//    public List<Booking> getBookingsByUser(int userId) {
//        return bookingDao.findByUserId(userId);
//    }
//
//    public List<Booking> getBookingsByEvent(int eventId) {
//        return bookingDao.findByEventId(eventId);
//    }
//
//    public Optional<Booking> getBookingById(int id) {
//        return bookingDao.findById(id);
//    }
//
//    public boolean createBooking(Booking booking) {
//        // Set initial values
//        booking.setId(bookingDao.getNextId());
//        booking.setBookingTime(LocalDateTime.now());
//        booking.setCancelled(false);
//
//        // Add to queue for processing in FIFO order
//        TicketQueue.enqueue(booking);
//
//        // Process the booking (in a real application, this might be done by a separate thread)
//        processBookingQueue();
//
//        return true;
//    }
//
//    // Process bookings from the queue
//    private void processBookingQueue() {
//        while (!TicketQueue.isEmpty()) {
//            Booking booking = TicketQueue.dequeue();
//
//            // Try to book seats for the event
//            if (eventService.bookSeats(booking.getEventId(), booking.getNumberOfTickets())) {
//                // Save the booking
//                bookingDao.save(booking);
//            }
//        }
//    }
//
//    public boolean updateBooking(Booking updatedBooking) {
//        Optional<Booking> existingBookingOpt = bookingDao.findById(updatedBooking.getId());
//
//        if (existingBookingOpt.isPresent()) {
//            Booking existingBooking = existingBookingOpt.get();
//
//            // Get the event
//            Optional<Event> eventOpt = eventService.getEventById(existingBooking.getEventId());
//            if (eventOpt.isEmpty()) {
//                return false;
//            }
//
//            Event event = eventOpt.get();
//
//            // Check if the event has already occurred
//            if (event.getDate().isBefore(LocalDateTime.now())) {
//                return false;
//            }
//
//            // Calculate seat difference
//            int seatDifference = updatedBooking.getNumberOfTickets() - existingBooking.getNumberOfTickets();
//
//            if (seatDifference > 0) {
//                // Requesting more seats
//                if (!eventService.bookSeats(event.getId(), seatDifference)) {
//                    return false;
//                }
//            } else if (seatDifference < 0) {
//                // Releasing seats
//                eventService.releaseSeats(event.getId(), Math.abs(seatDifference));
//            }
//
//            // Update the booking
//            return bookingDao.update(updatedBooking);
//        }
//
//        return false;
//    }
//
//    public boolean cancelBooking(int bookingId) {
//        Optional<Booking> bookingOpt = bookingDao.findById(bookingId);
//
//        if (bookingOpt.isPresent()) {
//            Booking booking = bookingOpt.get();
//
//            // Check if event has already occurred
//            Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());
//            if (eventOpt.isEmpty() || eventOpt.get().getDate().isBefore(LocalDateTime.now())) {
//                return false;
//            }
//
//            // Release the seats
//            eventService.releaseSeats(booking.getEventId(), booking.getNumberOfTickets());
//
//            // Cancel the booking
//            if (bookingDao.cancel(bookingId)) {
//                // Process refund if payment exists
//                paymentService.refundPayment(bookingId);
//                return true;
//            }
//        }
//
//        return false;
//    }
//}
package com.eventmanagement.service;

import com.eventmanagement.dao.BookingDao;
import com.eventmanagement.model.Booking;
import com.eventmanagement.model.Event;
import com.eventmanagement.util.TicketQueue;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class BookingService {
    private final BookingDao bookingDao;
    private final EventService eventService;

    @Autowired
    private PaymentService paymentService; // Field injection to break circular dependency

    @Autowired
    public BookingService(@Qualifier("dataPath") String dataPath,
                          EventService eventService) {
        this.bookingDao = new BookingDao(dataPath + "/bookings.txt");
        this.eventService = eventService;
    }

    public List<Booking> getAllBookings() {
        return bookingDao.findAll();
    }

    public List<Booking> getBookingsByUser(int userId) {
        return bookingDao.findByUserId(userId);
    }

    public List<Booking> getBookingsByEvent(int eventId) {
        return bookingDao.findByEventId(eventId);
    }

    public Optional<Booking> getBookingById(int id) {
        return bookingDao.findById(id);
    }

    public boolean createBooking(Booking booking) {
        // Set initial values
        booking.setId(bookingDao.getNextId());
        booking.setBookingTime(LocalDateTime.now());
        booking.setCancelled(false);

        // Add to queue for processing in FIFO order
        TicketQueue.enqueue(booking);

        // Process the booking (in a real application, this might be done by a separate thread)
        processBookingQueue();

        return true;
    }

    // Process bookings from the queue
    private void processBookingQueue() {
        while (!TicketQueue.isEmpty()) {
            Booking booking = TicketQueue.dequeue();

            // Try to book seats for the event
            if (eventService.bookSeats(booking.getEventId(), booking.getNumberOfTickets())) {
                // Save the booking
                bookingDao.save(booking);
            }
        }
    }

    public boolean updateBooking(Booking updatedBooking) {
        Optional<Booking> existingBookingOpt = bookingDao.findById(updatedBooking.getId());

        if (existingBookingOpt.isPresent()) {
            Booking existingBooking = existingBookingOpt.get();

            // Get the event
            Optional<Event> eventOpt = eventService.getEventById(existingBooking.getEventId());
            if (eventOpt.isEmpty()) {
                return false;
            }

            Event event = eventOpt.get();

            // Check if the event has already occurred
            if (event.getDate().isBefore(LocalDateTime.now())) {
                return false;
            }

            // Calculate seat difference
            int seatDifference = updatedBooking.getNumberOfTickets() - existingBooking.getNumberOfTickets();

            if (seatDifference > 0) {
                // Requesting more seats
                if (!eventService.bookSeats(event.getId(), seatDifference)) {
                    return false;
                }
            } else if (seatDifference < 0) {
                // Releasing seats
                eventService.releaseSeats(event.getId(), Math.abs(seatDifference));
            }

            // Update the booking
            return bookingDao.update(updatedBooking);
        }

        return false;
    }

    public boolean cancelBooking(int bookingId) {
        Optional<Booking> bookingOpt = bookingDao.findById(bookingId);

        if (bookingOpt.isPresent()) {
            Booking booking = bookingOpt.get();

            // Check if event has already occurred
            Optional<Event> eventOpt = eventService.getEventById(booking.getEventId());
            if (eventOpt.isEmpty() || eventOpt.get().getDate().isBefore(LocalDateTime.now())) {
                return false;
            }

            // Release the seats
            eventService.releaseSeats(booking.getEventId(), booking.getNumberOfTickets());

            // Cancel the booking
            if (bookingDao.cancel(bookingId)) {
                // Process refund if payment exists
                paymentService.refundPayment(bookingId);
                return true;
            }
        }

        return false;
    }
}