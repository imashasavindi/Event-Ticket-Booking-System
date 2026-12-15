package com.eventmanagement.util;

import com.eventmanagement.model.Booking;
import java.util.LinkedList;
import java.util.Queue;

/**
 * A queue implementation to manage ticket booking requests in FIFO order.
 * This implementation uses the Java Queue interface.
 */
public class TicketQueue {
    private static final Queue<Booking> bookingQueue = new LinkedList<>();

    /**
     * Add a booking request to the queue
     * @param booking the booking to be added
     */
    public static synchronized void enqueue(Booking booking) {
        bookingQueue.add(booking);
    }

    /**
     * Remove and return the next booking request from the queue
     * @return the next booking in the queue, or null if empty
     */
    public static synchronized Booking dequeue() {
        return bookingQueue.poll();
    }

    /**
     * View the next booking request without removing it
     * @return the next booking in the queue, or null if empty
     */
    public static synchronized Booking peek() {
        return bookingQueue.peek();
    }

    /**
     * Check if the queue is empty
     * @return true if the queue is empty, false otherwise
     */
    public static synchronized boolean isEmpty() {
        return bookingQueue.isEmpty();
    }

    /**
     * Get the current size of the queue
     * @return the number of bookings in the queue
     */
    public static synchronized int size() {
        return bookingQueue.size();
    }

    /**
     * Clear all bookings from the queue
     */
    public static synchronized void clear() {
        bookingQueue.clear();
    }
}