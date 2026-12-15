package com.eventmanagement.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Event implements Serializable, Comparable<Event> {
    private static final long serialVersionUID = 1L;
    private static final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private int id;
    private String name;
    private String description;
    private String venue;
    private LocalDateTime date;
    private double ticketPrice;
    private int totalSeats;
    private int availableSeats;
    private int creatorId;
    private int popularity; // Number of bookings/views
    private boolean approved;

    public Event() {
    }

    public Event(int id, String name, String description, String venue, LocalDateTime date,
                 double ticketPrice, int totalSeats, int availableSeats, int creatorId,
                 int popularity, boolean approved) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.venue = venue;
        this.date = date;
        this.ticketPrice = ticketPrice;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeats;
        this.creatorId = creatorId;
        this.popularity = popularity;
        this.approved = approved;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getVenue() {
        return venue;
    }

    public void setVenue(String venue) {
        this.venue = venue;
    }

    public LocalDateTime getDate() {
        return date;
    }

    public void setDate(LocalDateTime date) {
        this.date = date;
    }

    public double getTicketPrice() {
        return ticketPrice;
    }

    public void setTicketPrice(double ticketPrice) {
        this.ticketPrice = ticketPrice;
    }

    public int getTotalSeats() {
        return totalSeats;
    }

    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }

    public void setAvailableSeats(int availableSeats) {
        this.availableSeats = availableSeats;
    }

    public int getCreatorId() {
        return creatorId;
    }

    public void setCreatorId(int creatorId) {
        this.creatorId = creatorId;
    }

    public int getPopularity() {
        return popularity;
    }

    public void setPopularity(int popularity) {
        this.popularity = popularity;
    }

    public boolean isApproved() {
        return approved;
    }

    public void setApproved(boolean approved) {
        this.approved = approved;
    }

    public void incrementPopularity() {
        this.popularity++;
    }

    public boolean hasAvailableSeats() {
        return availableSeats > 0;
    }

    public void bookSeats(int count) {
        if (availableSeats >= count) {
            availableSeats -= count;
        }
    }

    @Override
    public String toString() {
        return id + "," + name + "," + description.replace(",", ";") + "," + venue + "," +
                date.format(formatter) + "," + ticketPrice + "," + totalSeats + "," +
                availableSeats + "," + creatorId + "," + popularity + "," + approved;
    }

    // Used to parse from file
    public static Event fromString(String line) {
        String[] parts = line.split(",");
        return new Event(
                Integer.parseInt(parts[0]),
                parts[1],
                parts[2].replace(";", ","),
                parts[3],
                LocalDateTime.parse(parts[4], formatter),
                Double.parseDouble(parts[5]),
                Integer.parseInt(parts[6]),
                Integer.parseInt(parts[7]),
                Integer.parseInt(parts[8]),
                Integer.parseInt(parts[9]),
                Boolean.parseBoolean(parts[10])
        );
    }

    // For comparing events (used in merge sort)
    @Override
    public int compareTo(Event other) {
        // Default sort by date
        return this.date.compareTo(other.date);
    }

    // Method to compare by popularity
    public static int compareByPopularity(Event e1, Event e2) {
        return Integer.compare(e2.getPopularity(), e1.getPopularity()); // Descending order
    }
}