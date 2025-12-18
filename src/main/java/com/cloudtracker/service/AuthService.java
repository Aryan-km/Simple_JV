package com.cloudtracker.service;

import com.cloudtracker.config.PasswordEncoder;
import com.cloudtracker.dao.UserDao;
import com.cloudtracker.model.User;

public class AuthService {

    private final UserDao userDao = new UserDao();

    public User login(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && PasswordEncoder.matches(password, user.getPasswordHash())) {
            return user;
        }
        return null;
    }

    public void register(String username, String password) {
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash(PasswordEncoder.hash(password));
        userDao.save(user);
    }
}
