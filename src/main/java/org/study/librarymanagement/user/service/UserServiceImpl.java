package org.study.librarymanagement.user.service;

import jakarta.mail.internet.MimeMessage;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.user.mapper.UserMapper;
import org.study.librarymanagement.user.vo.UserVO;

@Service
public class UserServiceImpl implements UserService {
    @Autowired
    private UserMapper userMapper;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JavaMailSender mailSender;

    @Override
    public UserVO getUserDetail(UserVO userVO) {
        return userMapper.getUserDetail(userVO);
    }

    @Override
    public int getUserJoinOK(UserVO userVO) {
        return userMapper.getUserJoinOK(userVO);
    }

    @Override
    public UserVO findByPhoneNumber(String phone) {
        return userMapper.findByPhoneNumber(phone);
    }

    @Override
    public void updateSnsInfo(UserVO userVO) {
        userMapper.updateSnsInfo(userVO);
    }

    @Override
    public void getUserSnsJoinOK(UserVO userVO) {
        userMapper.getUserSnsJoinOK(userVO);
    }

    @Override
    public boolean checkEmail(String email) {
        return userMapper.checkEmail(email) == 0;
    }

    @Override
    public UserVO findByNameAndPhone(String name, String phone) {
        return userMapper.findByNameAndPhone(name, phone);
    }
    @Override
    public void sendTempPassword(String name, String phone, String email) {
        // 1. 이름+전화번호로 회원 조회
        UserVO user = userMapper.findByNameAndPhone(name, phone);
        if (user == null) {
            throw new RuntimeException("일치하는 회원 정보를 찾을 수 없습니다.");
        }
        // 이메일 검증 추가
        if (!user.getEmail().equals(email)) {
            throw new RuntimeException("일치하는 회원 정보를 찾을 수 없습니다.");
        }
        // 2. 임시 비밀번호 생성 (영문+숫자+특수문자 10자리)
        String tempPw = generateTempPassword();

        // 3. DB 업데이트
        userMapper.updatePassword(user.getEmail(), passwordEncoder.encode(tempPw));

        // 4. 이메일 발송
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
            helper.setFrom("hng1226@naver.com", "서울작은도서관");
            helper.setTo(user.getEmail());
            helper.setSubject("[서울작은도서관] 임시 비밀번호 안내");
            helper.setText(
                    "<div style='font-family:sans-serif;max-width:480px;margin:0 auto'>" +
                            "<h2 style='color:#2563eb'>임시 비밀번호 안내</h2>" +
                            "<p>" + user.getName() + "님, 안녕하세요.</p>" +
                            "<p>요청하신 임시 비밀번호를 안내해 드립니다.</p>" +
                            "<div style='font-size:1.5rem;font-weight:bold;letter-spacing:.25rem;" +
                            "background:#f1f5f9;padding:1rem 2rem;border-radius:8px;" +
                            "text-align:center;margin:1rem 0'>" + tempPw + "</div>" +
                            "<p style='color:#64748b;font-size:.875rem'>" +
                            "로그인 후 반드시 비밀번호를 변경해 주세요.</p>" +
                            "</div>",
                    true
            );
            mailSender.send(message);
        } catch (Exception e) {
            throw new RuntimeException("이메일 발송에 실패했습니다.");
        }
    }

    @Override
    public UserVO findDeletedByEmail(String email) {
        return userMapper.findDeletedByEmail(email);
    }

    @Override
    public void reactivateUser(UserVO userVO) {
        userMapper.reactivateUser(userVO);
    }

    @Override
    public void updateLastLoginAt(String userId) {
        userMapper.updateLastLoginAt(userId);
    }

    // 임시 비밀번호 생성 (영문 대소문자 + 숫자 + 특수문자 10자리)
    private String generateTempPassword() {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%";
        StringBuilder sb = new StringBuilder();
        java.util.Random random = new java.util.Random();
        for (int i = 0; i < 10; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        return sb.toString();
    }
}
