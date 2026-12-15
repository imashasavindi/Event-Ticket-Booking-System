package com.eventmanagement.dao;

import com.eventmanagement.model.User;
import java.util.List;
import java.util.Optional;

public class UserDao {
    private final FileDao<User> fileDao;

    public UserDao(String filePath) {
        this.fileDao = new FileDao<>(filePath, User::fromString);
    }

    public List<User> findAll() {
        return fileDao.findAll();
    }

    public Optional<User> findById(int id) {
        return findAll().stream()
                .filter(user -> user.getId() == id)
                .findFirst();
    }

    public Optional<User> findByUsername(String username) {
        return findAll().stream()
                .filter(user -> user.getUsername().equals(username))
                .findFirst();
    }

    public Optional<User> findByEmail(String email) {
        return findAll().stream()
                .filter(user -> user.getEmail().equals(email))
                .findFirst();
    }

    public boolean save(User user) {
        // If user doesn't exist, create new user
        if (findById(user.getId()).isEmpty()) {
            fileDao.save(user);
            return true;
        }
        return false;
    }

    public boolean update(User updatedUser) {
        List<User> users = findAll();
        boolean updated = false;

        for (int i = 0; i < users.size(); i++) {
            if (users.get(i).getId() == updatedUser.getId()) {
                users.set(i, updatedUser);
                updated = true;
                break;
            }
        }

        if (updated) {
            fileDao.update(users);
        }
        return updated;
    }

    public boolean delete(int id) {
        List<User> users = findAll();
        boolean removed = users.removeIf(user -> user.getId() == id);

        if (removed) {
            fileDao.delete(users);
        }
        return removed;
    }

    public int getNextId() {
        List<User> users = findAll();
        return users.isEmpty() ? 1 : users.stream().mapToInt(User::getId).max().getAsInt() + 1;
    }
}