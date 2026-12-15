package com.eventmanagement.dao;

import com.eventmanagement.model.Payment;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class PaymentDao {
    private final FileDao<Payment> fileDao;

    public PaymentDao(String filePath) {
        this.fileDao = new FileDao<>(filePath, Payment::fromString);
    }

    public List<Payment> findAll() {
        return fileDao.findAll();
    }

    public Optional<Payment> findById(int id) {
        return findAll().stream()
                .filter(payment -> payment.getId() == id)
                .findFirst();
    }

    public Optional<Payment> findByBookingId(int bookingId) {
        return findAll().stream()
                .filter(payment -> payment.getBookingId() == bookingId)
                .findFirst();
    }

    public List<Payment> findByStatus(String status) {
        return findAll().stream()
                .filter(payment -> payment.getStatus().equals(status))
                .collect(Collectors.toList());
    }

    public boolean save(Payment payment) {
        // If payment doesn't exist, create new payment
        if (findById(payment.getId()).isEmpty()) {
            fileDao.save(payment);
            return true;
        }
        return false;
    }

    public boolean update(Payment updatedPayment) {
        List<Payment> payments = findAll();
        boolean updated = false;

        for (int i = 0; i < payments.size(); i++) {
            if (payments.get(i).getId() == updatedPayment.getId()) {
                payments.set(i, updatedPayment);
                updated = true;
                break;
            }
        }

        if (updated) {
            fileDao.update(payments);
        }
        return updated;
    }

    public boolean updateStatus(int id, String newStatus) {
        Optional<Payment> paymentOpt = findById(id);
        if (paymentOpt.isPresent()) {
            Payment payment = paymentOpt.get();
            payment.setStatus(newStatus);
            return update(payment);
        }
        return false;
    }

    public int getNextId() {
        List<Payment> payments = findAll();
        return payments.isEmpty() ? 1 : payments.stream().mapToInt(Payment::getId).max().getAsInt() + 1;
    }
}