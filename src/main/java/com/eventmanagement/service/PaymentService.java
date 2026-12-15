//package com.eventmanagement.service;
//
//import com.eventmanagement.dao.PaymentDao;
//import com.eventmanagement.model.Payment;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.beans.factory.annotation.Qualifier;
//import org.springframework.stereotype.Service;
//
//import java.time.LocalDateTime;
//import java.util.List;
//import java.util.Optional;
//import java.util.UUID;
//
//@Service
//public class PaymentService {
//    private final PaymentDao paymentDao;
//
//    @Autowired
//    public PaymentService(@Qualifier("dataPath") String dataPath) {
//        this.paymentDao = new PaymentDao(dataPath + "/payments.txt");
//    }
//
//    public List<Payment> getAllPayments() {
//        return paymentDao.findAll();
//    }
//
//    public Optional<Payment> getPaymentById(int id) {
//        return paymentDao.findById(id);
//    }
//
//    public Optional<Payment> getPaymentByBookingId(int bookingId) {
//        return paymentDao.findByBookingId(bookingId);
//    }
//
//    public boolean processPayment(int bookingId, double amount, String paymentMethod) {
//        // Check if payment already exists
//        if (paymentDao.findByBookingId(bookingId).isPresent()) {
//            return false;
//        }
//
//        // Create new payment
//        Payment payment = new Payment();
//        payment.setId(paymentDao.getNextId());
//        payment.setBookingId(bookingId);
//        payment.setAmount(amount);
//        payment.setPaymentTime(LocalDateTime.now());
//        payment.setPaymentMethod(paymentMethod);
//        payment.setTransactionId(generateTransactionId());
//        payment.setStatus("COMPLETED"); // In a real system, this would depend on payment gateway response
//
//        return paymentDao.save(payment);
//    }
//
//    public boolean refundPayment(int bookingId) {
//        Optional<Payment> paymentOpt = paymentDao.findByBookingId(bookingId);
//
//        if (paymentOpt.isPresent()) {
//            Payment payment = paymentOpt.get();
//
//            // Only allow refund for completed payments
//            if ("COMPLETED".equals(payment.getStatus())) {
//                payment.setStatus("REFUNDED");
//                return paymentDao.update(payment);
//            }
//        }
//
//        return false;
//    }
//
//    public boolean updatePaymentStatus(int paymentId, String newStatus) {
//        return paymentDao.updateStatus(paymentId, newStatus);
//    }
//
//    // Generate a random transaction ID
//    private String generateTransactionId() {
//        return "TXN-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
//    }
//}
package com.eventmanagement.service;

import com.eventmanagement.dao.PaymentDao;
import com.eventmanagement.model.Booking;
import com.eventmanagement.model.Payment;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class PaymentService {
    private final PaymentDao paymentDao;

    @Autowired
    private BookingService bookingService; // Field injection to break circular dependency

    @Autowired
    public PaymentService(@Qualifier("dataPath") String dataPath) {
        this.paymentDao = new PaymentDao(dataPath + "/payments.txt");
    }

    public List<Payment> getAllPayments() {
        return paymentDao.findAll();
    }

    public Optional<Payment> getPaymentById(int id) {
        return paymentDao.findById(id);
    }

    public Optional<Payment> getPaymentByBookingId(int bookingId) {
        return paymentDao.findByBookingId(bookingId);
    }

    public List<Payment> getPaymentsByUser(int userId) {
        List<Payment> allPayments = paymentDao.findAll();
        List<Booking> userBookings = bookingService.getBookingsByUser(userId);

        return allPayments.stream()
                .filter(payment -> userBookings.stream()
                        .anyMatch(booking -> booking.getId() == payment.getBookingId()))
                .collect(Collectors.toList());
    }

    public List<Payment> findByStatus(String status) {
        return paymentDao.findByStatus(status);
    }

    public boolean processPayment(int bookingId, double amount, String paymentMethod) {
        // Check if payment already exists
        if (paymentDao.findByBookingId(bookingId).isPresent()) {
            return false;
        }

        // Create new payment
        Payment payment = new Payment();
        payment.setId(paymentDao.getNextId());
        payment.setBookingId(bookingId);
        payment.setAmount(amount);
        payment.setPaymentTime(LocalDateTime.now());
        payment.setPaymentMethod(paymentMethod);
        payment.setTransactionId(generateTransactionId());
        payment.setStatus("COMPLETED"); // In a real system, this would depend on payment gateway response

        return paymentDao.save(payment);
    }

    public boolean refundPayment(int bookingId) {
        Optional<Payment> paymentOpt = paymentDao.findByBookingId(bookingId);

        if (paymentOpt.isPresent()) {
            Payment payment = paymentOpt.get();

            // Only allow refund for completed payments
            if ("COMPLETED".equals(payment.getStatus())) {
                payment.setStatus("REFUNDED");
                return paymentDao.update(payment);
            }
        }

        return false;
    }

    public boolean updatePaymentStatus(int paymentId, String newStatus) {
        return paymentDao.updateStatus(paymentId, newStatus);
    }

    // Generate a random transaction ID
    private String generateTransactionId() {
        return "TXN-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}