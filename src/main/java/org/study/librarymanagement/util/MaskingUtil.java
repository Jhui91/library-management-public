package org.study.librarymanagement.util;

public class MaskingUtil {
    // 이름 마스킹: 김철수 → 김*수, 김철 → 김*
    public static String maskName(String name) {
        if (name == null || name.length() <= 1) return name;
        if (name.length() == 2) {
            return name.charAt(0) + "*";
        }
        String middle = "*".repeat(name.length() - 2);
        return name.charAt(0) + middle + name.charAt(name.length() - 1);
    }

    // 이메일 마스킹: example@library.com → ex***@library.com
    public static String maskEmail(String email) {
        if (email == null || !email.contains("@")) return email;
        String[] parts = email.split("@");
        String local = parts[0];
        String domain = parts[1];
        if (local.length() <= 2) {
            return local.charAt(0) + "***@" + domain;
        }
        String visible = local.substring(0, 2);
        String masked = "*".repeat(local.length() - 2);
        return visible + masked + "@" + domain;
    }
}
