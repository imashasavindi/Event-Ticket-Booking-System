package com.eventmanagement.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Payment implements Serializable {
    private static final long serialVersionUID = 1L;
    private static final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private int id;
    private int bookingId;
    private double amount;
    private LocalDateTime paymentTime;
    private String paymentMethod;
    private String transactionId;
    private String status; // "PENDING", "COMPLETED", "FAILED", "REFUNDED"

    public Payment() {
    }

    public Payment(int id, int bookingId, double amount, LocalDateTime paymentTime,
                   String paymentMethod, String transactionId, String status) {
        this.id = id;
        this.bookingId = bookingId;
        this.amount = amount;
        this.paymentTime = paymentTime;
        this.paymentMethod = paymentMethod;
        this.transactionId = transactionId;
        this.status = status;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getBookingId() {
        return bookingId;
    }

    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public LocalDateTime getPaymentTime() {
        return paymentTime;
    }

    public void setPaymentTime(LocalDateTime paymentTime) {
        this.paymentTime = paymentTime;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return id + "," + bookingId + "," + amount + "," + paymentTime.format(formatter) + "," +
                paymentMethod + "," + transactionId + "," + status;
    }

    // Used to parse from file
    public static Payment fromString(String line) {
        String[] parts = line.split(",");
        return new Payment(
                Integer.parseInt(parts[0]),
                Integer.parseInt(parts[1]),
                Double.parseDouble(parts[2]),
                LocalDateTime.parse(parts[3], formatter),
                parts[4],
                parts[5],
                parts[6]
        );
    }
}