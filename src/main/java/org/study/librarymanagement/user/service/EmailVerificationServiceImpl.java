package org.study.librarymanagement.user.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.user.mapper.EmailVerificationMapper;
import org.study.librarymanagement.user.vo.EmailVerificationVO;

import jakarta.mail.internet.MimeMessage;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Random;

@Slf4j
@Service
public class EmailVerificationServiceImpl implements EmailVerificationService {

    @Autowired
    private EmailVerificationMapper emailVerificationMapper;

    @Autowired
    private JavaMailSender mailSender;
    @Value("${spring.mail.username}")
    private String from;

    // 인증코드 유효시간 5분
    private static final int EXPIRE_MINUTES = 5;

    @Override
    public void sendCode(String email) {
        // 1. 6자리 랜덤 숫자 코드 생성
        String code = String.format("%06d", new Random().nextInt(1000000));

        // 2. 만료시간 계산 (현재 + 5분)
        String expiresAt = LocalDateTime.now(ZoneId.of("Asia/Seoul"))
                .plusMinutes(EXPIRE_MINUTES)
                .format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));

        // 3. DB 저장
        EmailVerificationVO vo = new EmailVerificationVO();
        vo.setEmail(email);
        vo.setCode(code);
        vo.setExpiresAt(expiresAt);
        emailVerificationMapper.insertCode(vo);

        // 4. 이메일 발송
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
            helper.setTo(email);
            helper.setFrom(from);
            helper.setSubject("[서울작은도서관] 이메일 인증 코드");
            helper.setText(
                    "<div style='font-family:sans-serif;max-width:480px;margin:0 auto'>" +
                            "<h2 style='color:#2563eb'>서울작은도서관 이메일 인증</h2>" +
                            "<p>아래 인증 코드를 입력해 주세요.</p>" +
                            "<div style='font-size:2rem;font-weight:bold;letter-spacing:.5rem;" +
                            "background:#f1f5f9;padding:1rem 2rem;border-radius:8px;" +
                            "text-align:center;margin:1rem 0'>" + code + "</div>" +
                            "<p style='color:#64748b;font-size:.875rem'>" +
                            "인증 코드는 <strong>" + EXPIRE_MINUTES + "분</strong> 동안 유효합니다.</p>" +
                            "</div>",
                    true
            );
            mailSender.send(message);
            log.info("인증 이메일 발송 완료 : {}", email);
        } catch (Exception e) {
            log.error("이메일 발송 오류 : {}", e.getMessage());
            throw new RuntimeException("이메일 발송에 실패했습니다.");
        }
    }

    @Override
    public boolean verifyCode(String email, String code) {
        // 유효한 코드 조회
        EmailVerificationVO vo = new EmailVerificationVO();
        vo.setEmail(email);
        vo.setCode(code);
        EmailVerificationVO result = emailVerificationMapper.findValidCode(vo);

        if (result == null) {
            return false;
        }

        // 사용완료 처리
        emailVerificationMapper.updateIsUsed(result);
        return true;
    }
}