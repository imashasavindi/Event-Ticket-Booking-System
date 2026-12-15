package com.eventmanagement.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Utility class for handling password hashing and validation
 */
public class PasswordUtil {

    // Work factor for BCrypt (higher is more secure but slower)
    private static final int BCRYPT_ROUNDS = 12;

    /**
     * Hash a password using BCrypt
     * @param plainTextPassword the password to hash
     * @return the hashed password
     */
    public static String hashPassword(String plainTextPassword) {
        return BCrypt.hashpw(plainTextPassword, BCrypt.gensalt(BCRYPT_ROUNDS));
    }

    /**
     * Verify a password against a hashed password
     * @param plainTextPassword the password to check
     * @param hashedPassword the hashed password to check against
     * @return true if the password matches, false otherwise
     */
    public static boolean checkPassword(String plainTextPassword, String hashedPassword) {
        return BCrypt.checkpw(plainTextPassword, hashedPassword);
    }
}