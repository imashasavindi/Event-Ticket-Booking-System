package com.eventmanagement.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Booking implements Serializable {
    private static final long serialVersionUID = 1L;
    private static final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private int id;
    private int userId;
    private int eventId;
    private int numberOfTickets;
    private LocalDateTime bookingTime;
    private String seatNumbers;
    private boolean cancelled;

    public Booking() {
    }

    public Booking(int id, int userId, int eventId, int numberOfTickets,
                   LocalDateTime bookingTime, String seatNumbers, boolean cancelled) {
        this.id = id;
        this.userId = userId;
        this.eventId = eventId;
        this.numberOfTickets = numberOfTickets;
        this.bookingTime = bookingTime;
        this.seatNumbers = seatNumbers;
        this.cancelled = cancelled;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getEventId() {
        return eventId;
    }

    public void setEventId(int eventId) {
        this.eventId = eventId;
    }

    public int getNumberOfTickets() {
        return numberOfTickets;
    }

    public void setNumberOfTickets(int numberOfTickets) {
        this.numberOfTickets = numberOfTickets;
    }

    public LocalDateTime getBookingTime() {
        return bookingTime;
    }

    public void setBookingTime(LocalDateTime bookingTime) {
        this.bookingTime = bookingTime;
    }

    public String getSeatNumbers() {
        return seatNumbers;
    }

    public void setSeatNumbers(String seatNumbers) {
        this.seatNumbers = seatNumbers;
    }

    public boolean isCancelled() {
        return cancelled;
    }

    public void setCancelled(boolean cancelled) {
        this.cancelled = cancelled;
    }

    @Override
    public String toString() {
        return id + "," + userId + "," + eventId + "," + numberOfTickets + "," +
                bookingTime.format(formatter) + "," + seatNumbers + "," + cancelled;
    }

    // Used to parse from file
    public static Booking fromString(String line) {
        String[] parts = line.split(",");
        return new Booking(
                Integer.parseInt(parts[0]),
                Integer.parseInt(parts[1]),
                Integer.parseInt(parts[2]),
                Integer.parseInt(parts[3]),
                LocalDateTime.parse(parts[4], formatter),
                parts[5],
                Boolean.parseBoolean(parts[6])
        );
    }
}