package org.study.librarymanagement.user.service;

public interface EmailVerificationService {
    // 인증코드 생성 후 이메일 발송
    void sendCode(String email);
    // 인증코드 검증
    boolean verifyCode(String email, String code);
}