package com.koreait.movie.util;

import java.util.regex.Pattern;

public class ValidationUtil {

    // 날짜 포맷 체크
    private static final Pattern DATE_PATTERN = Pattern.compile("^\\d{4}-\\d{2}-\\d{2}$");

    public static boolean isValidDate(String date) {
        if (date == null || date.trim().isEmpty()) {
            return false;
        }
        return DATE_PATTERN.matcher(date.trim()).matches();
    }

    public static boolean isValidItemPerPage(String itemPerPage) {
        if (itemPerPage == null || itemPerPage.trim().isEmpty()) {
            return false;
        }

        try {
            int count = Integer.parseInt(itemPerPage.trim());
            // 출력 (1이상 10이하 정수)
            return count >= 1 && count <= 10;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    public static boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }

    public static String formatDateForApi(String date) {
        if (date == null) return "";
        return date.replace("-", "");
    }
}