package com.cloudtracker.config;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordEncoder {

    public static String hash(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt());
    }

    public static boolean matches(String raw, String hashed) {
        return BCrypt.checkpw(raw, hashed);
    }
}
