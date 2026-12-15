package com.eventmanagement.service;

import com.eventmanagement.dao.UserDao;
import com.eventmanagement.model.User;
import com.eventmanagement.util.PasswordUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {
    private final UserDao userDao;

    @Autowired
    public UserService(@Qualifier("dataPath") String dataPath) {
        this.userDao = new UserDao(dataPath + "/users.txt");
    }

    public List<User> getAllUsers() {
        return userDao.findAll();
    }

    public Optional<User> getUserById(int id) {
        return userDao.findById(id);
    }

    public Optional<User> getUserByUsername(String username) {
        return userDao.findByUsername(username);
    }

    public boolean isUsernameAvailable(String username) {
        return userDao.findByUsername(username).isEmpty();
    }

    public boolean isEmailAvailable(String email) {
        return userDao.findByEmail(email).isEmpty();
    }

    public boolean registerUser(User user) {
        // Check if username or email already exists
        if (!isUsernameAvailable(user.getUsername()) || !isEmailAvailable(user.getEmail())) {
            return false;
        }

        // Set ID and hash password
        user.setId(userDao.getNextId());
        user.setPassword(PasswordUtil.hashPassword(user.getPassword()));

        return userDao.save(user);
    }

    public Optional<User> login(String username, String password) {
        Optional<User> user = userDao.findByUsername(username);

        if (user.isPresent() && PasswordUtil.checkPassword(password, user.get().getPassword())) {
            return user;
        }

        return Optional.empty();
    }

    public boolean updateUser(User user) {
        // Ensure we're not changing the username to one that already exists
        Optional<User> existingUser = userDao.findByUsername(user.getUsername());
        if (existingUser.isPresent() && existingUser.get().getId() != user.getId()) {
            return false;
        }

        // Ensure we're not changing the email to one that already exists
        existingUser = userDao.findByEmail(user.getEmail());
        if (existingUser.isPresent() && existingUser.get().getId() != user.getId()) {
            return false;
        }

        return userDao.update(user);
    }

    public boolean changePassword(int userId, String currentPassword, String newPassword) {
        Optional<User> userOpt = userDao.findById(userId);

        if (userOpt.isPresent()) {
            User user = userOpt.get();

            // Verify the current password
            if (PasswordUtil.checkPassword(currentPassword, user.getPassword())) {
                // Set the new password
                user.setPassword(PasswordUtil.hashPassword(newPassword));
                return userDao.update(user);
            }
        }

        return false;
    }

    public boolean deleteUser(int id) {
        return userDao.delete(id);
    }
}