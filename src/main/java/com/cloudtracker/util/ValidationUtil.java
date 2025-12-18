package com.cloudtracker.util;

public class ValidationUtil {

    public static boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }

    public static boolean isPositive(double value) {
        return value >= 0;
    }
}
