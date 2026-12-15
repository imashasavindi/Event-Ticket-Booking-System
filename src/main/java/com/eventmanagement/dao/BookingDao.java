package com.eventmanagement.dao;

import com.eventmanagement.model.Booking;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class BookingDao {
    private final FileDao<Booking> fileDao;

    public BookingDao(String filePath) {
        this.fileDao = new FileDao<>(filePath, Booking::fromString);
    }

    public List<Booking> findAll() {
        return fileDao.findAll();
    }

    public List<Booking> findByUserId(int userId) {
        return findAll().stream()
                .filter(booking -> booking.getUserId() == userId && !booking.isCancelled())
                .collect(Collectors.toList());
    }

    public List<Booking> findByEventId(int eventId) {
        return findAll().stream()
                .filter(booking -> booking.getEventId() == eventId && !booking.isCancelled())
                .collect(Collectors.toList());
    }

    public Optional<Booking> findById(int id) {
        return findAll().stream()
                .filter(booking -> booking.getId() == id)
                .findFirst();
    }

    public boolean save(Booking booking) {
        // If booking doesn't exist, create new booking
        if (findById(booking.getId()).isEmpty()) {
            fileDao.save(booking);
            return true;
        }
        return false;
    }

    public boolean update(Booking updatedBooking) {
        List<Booking> bookings = findAll();
        boolean updated = false;

        for (int i = 0; i < bookings.size(); i++) {
            if (bookings.get(i).getId() == updatedBooking.getId()) {
                bookings.set(i, updatedBooking);
                updated = true;
                break;
            }
        }

        if (updated) {
            fileDao.update(bookings);
        }
        return updated;
    }

    public boolean cancel(int id) {
        Optional<Booking> bookingOpt = findById(id);
        if (bookingOpt.isPresent()) {
            Booking booking = bookingOpt.get();
            booking.setCancelled(true);
            return update(booking);
        }
        return false;
    }

    public int getNextId() {
        List<Booking> bookings = findAll();
        return bookings.isEmpty() ? 1 : bookings.stream().mapToInt(Booking::getId).max().getAsInt() + 1;
    }
}