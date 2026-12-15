package com.eventmanagement.service;

import com.eventmanagement.dao.EventDao;
import com.eventmanagement.model.Event;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class EventService {
    private final EventDao eventDao;

    @Autowired
    public EventService(@Qualifier("dataPath") String dataPath) {
        this.eventDao = new EventDao(dataPath + "/events.txt");
    }

    public List<Event> getAllEvents() {
        return eventDao.findAll();
    }

    public List<Event> getAllApprovedEvents() {
        return eventDao.findAllApproved();
    }

    public List<Event> getAllFutureEvents() {
        return eventDao.findAllFuture();
    }

    public List<Event> getEventsByCreator(int creatorId) {
        return eventDao.findByCreator(creatorId);
    }

    public Optional<Event> getEventById(int id) {
        return eventDao.findById(id);
    }

    public List<Event> getEventsSortedByDate() {
        return eventDao.sortByDate();
    }

    public List<Event> getEventsSortedByPopularity() {
        return eventDao.sortByPopularity();
    }

    public boolean createEvent(Event event) {
        event.setId(eventDao.getNextId());
        event.setApproved(false); // New events need admin approval
        event.setPopularity(0);
        event.setAvailableSeats(event.getTotalSeats());

        return eventDao.save(event);
    }

    public boolean updateEvent(Event event) {
        Optional<Event> existingEvent = eventDao.findById(event.getId());

        if (existingEvent.isPresent()) {
            // Prevent changing the event if it's too close to the event date
            LocalDateTime now = LocalDateTime.now();
            LocalDateTime eventTime = existingEvent.get().getDate();

            // Only allow changes if event is more than 24 hours away
            if (eventTime.isAfter(now.plusHours(24))) {
                // Preserve available seats calculation
                int seatsBooked = existingEvent.get().getTotalSeats() - existingEvent.get().getAvailableSeats();
                int newAvailableSeats = event.getTotalSeats() - seatsBooked;
                event.setAvailableSeats(Math.max(0, newAvailableSeats));

                return eventDao.update(event);
            }
        }

        return false;
    }

    public boolean approveEvent(int eventId) {
        Optional<Event> eventOpt = eventDao.findById(eventId);

        if (eventOpt.isPresent()) {
            Event event = eventOpt.get();
            event.setApproved(true);
            return eventDao.update(event);
        }

        return false;
    }

    public boolean deleteEvent(int id) {
        Optional<Event> eventOpt = eventDao.findById(id);

        if (eventOpt.isPresent()) {
            Event event = eventOpt.get();

            // Only allow deletion if the event is in the future
            if (event.getDate().isAfter(LocalDateTime.now())) {
                return eventDao.delete(id);
            }
        }

        return false;
    }

    public boolean bookSeats(int eventId, int numberOfSeats) {
        Optional<Event> eventOpt = eventDao.findById(eventId);

        if (eventOpt.isPresent()) {
            Event event = eventOpt.get();

            if (event.getAvailableSeats() >= numberOfSeats) {
                event.bookSeats(numberOfSeats);
                event.incrementPopularity();
                return eventDao.update(event);
            }
        }

        return false;
    }

    public boolean releaseSeats(int eventId, int numberOfSeats) {
        Optional<Event> eventOpt = eventDao.findById(eventId);

        if (eventOpt.isPresent()) {
            Event event = eventOpt.get();
            event.setAvailableSeats(event.getAvailableSeats() + numberOfSeats);
            return eventDao.update(event);
        }

        return false;
    }
}