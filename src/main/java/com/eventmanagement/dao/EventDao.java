package com.eventmanagement.dao;

import com.eventmanagement.model.Event;
import com.eventmanagement.util.MergeSort;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class EventDao {
    private final FileDao<Event> fileDao;

    public EventDao(String filePath) {
        this.fileDao = new FileDao<>(filePath, Event::fromString);
    }

    public List<Event> findAll() {
        return fileDao.findAll();
    }

    public List<Event> findAllApproved() {
        return findAll().stream()
                .filter(Event::isApproved)
                .collect(Collectors.toList());
    }

    public List<Event> findAllFuture() {
        LocalDateTime now = LocalDateTime.now();
        return findAllApproved().stream()
                .filter(e -> e.getDate().isAfter(now))
                .collect(Collectors.toList());
    }

    public List<Event> findByCreator(int creatorId) {
        return findAll().stream()
                .filter(event -> event.getCreatorId() == creatorId)
                .collect(Collectors.toList());
    }

    public Optional<Event> findById(int id) {
        return findAll().stream()
                .filter(event -> event.getId() == id)
                .findFirst();
    }

    public List<Event> sortByDate() {
        List<Event> events = findAllFuture();
        MergeSort.mergeSort(events); // Uses default compareTo which sorts by date
        return events;
    }

    public List<Event> sortByPopularity() {
        List<Event> events = findAllFuture();
        MergeSort.mergeSort(events, Event::compareByPopularity);
        return events;
    }

    public boolean save(Event event) {
        // If event doesn't exist, create new event
        if (findById(event.getId()).isEmpty()) {
            fileDao.save(event);
            return true;
        }
        return false;
    }

    public boolean update(Event updatedEvent) {
        List<Event> events = findAll();
        boolean updated = false;

        for (int i = 0; i < events.size(); i++) {
            if (events.get(i).getId() == updatedEvent.getId()) {
                events.set(i, updatedEvent);
                updated = true;
                break;
            }
        }

        if (updated) {
            fileDao.update(events);
        }
        return updated;
    }

    public boolean delete(int id) {
        List<Event> events = findAll();
        boolean removed = events.removeIf(event -> event.getId() == id);

        if (removed) {
            fileDao.delete(events);
        }
        return removed;
    }

    public int getNextId() {
        List<Event> events = findAll();
        return events.isEmpty() ? 1 : events.stream().mapToInt(Event::getId).max().getAsInt() + 1;
    }
}