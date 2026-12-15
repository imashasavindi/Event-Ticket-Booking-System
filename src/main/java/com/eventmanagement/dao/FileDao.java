package com.eventmanagement.dao;

import java.io.*;
import java.nio.file.*;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.locks.ReadWriteLock;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import java.util.function.Function;

public class FileDao<T> {
    private final String filePath;
    private final Function<String, T> fromString;
    private final ReadWriteLock lock = new ReentrantReadWriteLock();

    public FileDao(String filePath, Function<String, T> fromString) {
        this.filePath = filePath;
        this.fromString = fromString;

        // Create file if it doesn't exist
        try {
            File file = new File(filePath);
            if (!file.exists()) {
                File directory = file.getParentFile();
                if (directory != null && !directory.exists()) {
                    directory.mkdirs();
                }
                file.createNewFile();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // Read all records
    public List<T> findAll() {
        List<T> items = new ArrayList<>();
        lock.readLock().lock();
        try {
            List<String> lines = Files.readAllLines(Paths.get(filePath));
            for (String line : lines) {
                if (!line.trim().isEmpty()) {
                    items.add(fromString.apply(line));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        } finally {
            lock.readLock().unlock();
        }
        return items;
    }

    // Save all records
    public void saveAll(List<T> items) {
        lock.writeLock().lock();
        try {
            List<String> lines = new ArrayList<>();
            for (T item : items) {
                lines.add(item.toString());
            }
            Files.write(Paths.get(filePath), lines);
        } catch (IOException e) {
            e.printStackTrace();
        } finally {
            lock.writeLock().unlock();
        }
    }

    // Append a single record
    public void save(T item) {
        lock.writeLock().lock();
        try {
            Files.write(Paths.get(filePath),
                    (item.toString() + System.lineSeparator()).getBytes(),
                    StandardOpenOption.APPEND);
        } catch (IOException e) {
            e.printStackTrace();
        } finally {
            lock.writeLock().unlock();
        }
    }

    // Update (by rewriting the file)
    public void update(List<T> items) {
        saveAll(items);
    }

    // Delete (by rewriting without the item)
    public void delete(List<T> updatedItems) {
        saveAll(updatedItems);
    }
}