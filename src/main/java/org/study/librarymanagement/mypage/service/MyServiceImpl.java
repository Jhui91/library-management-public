package org.study.librarymanagement.mypage.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.admin.service.AdminNotificationService;
import org.study.librarymanagement.mypage.mapper.MyPageMapper;
import org.study.librarymanagement.user.dto.UpdateProfileRequest;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;
import java.util.Objects;

@Service
public class MyServiceImpl implements MyPageService {
    @Autowired
    private MyPageMapper myPageMapper;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Autowired
    private AdminNotificationService adminNotificationService;

    @Override
    public int getCountLoan(UserVO uvo) {
        return myPageMapper.getCountLoan(uvo);
    }

    @Override
    public int getCountReserve(UserVO uvo) {
        return myPageMapper.getCountReserve(uvo);
    }

    @Override
    public int getCountWish(UserVO uvo) {
        return myPageMapper.getCountWish(uvo);
    }

    @Override
    public int getCountRequest(UserVO uvo) {
        return myPageMapper.getCountRequest(uvo);
    }

    @Override
    public List<BookDto> getRecentLoans(UserVO uvo) {
        return myPageMapper.getRecentLoans(uvo);
    }

    @Override
    public void updateProfile(String userId, UpdateProfileRequest form) {
        //1. 기존 사용자 조회
        UserVO dbUser = myPageMapper.findById(userId);

        if (dbUser == null) {
            throw new RuntimeException("사용자를 찾을 수 없습니다.");
        }

        String oldGrade = dbUser.getGrade();

        //2. 기본 정보 업데이트
        dbUser.setName(form.getName());
        dbUser.setPhone(form.getPhone());
        dbUser.setAddress(form.getAddress());

        // 주소에 '서울' 포함 여부로 등급 결정
        String address = form.getAddress();
        String newGrade;
        if (address != null && address.contains("서울")) {
            newGrade = "regular";
        } else {
            newGrade = "associate";
        }
        dbUser.setGrade(newGrade);

        //3. 비밀번호 변경 (입력된 경우만)
        String newPw = form.getNewPassword();
        String confirmPw = form.getConfirmPassword();
        if (newPw != null && !newPw.trim().isEmpty()) {
            if (newPw.length() < 8) {
                throw new RuntimeException("비밀번호는 8자 이상이어야 합니다.");
            }
            if (!Objects.equals(newPw, confirmPw)) {
                throw new RuntimeException("비밀번호가 일치하지 않습니다.");
            }
            dbUser.setPasswordHash(passwordEncoder.encode(newPw));
        }
        //4. DB 반영
        myPageMapper.updateUser(dbUser);

        if (!newGrade.equals(oldGrade)) {
            try {
                adminNotificationService.sendGradeChangeNotification(userId, oldGrade, newGrade);
            } catch (Exception e) {
                // 알림 실패는 프로필 업데이트에 영향 없음
            }
        }
    }

    @Override
    public void withdraw(String userId) {
        // 대출 중 확인
        int loanCount = myPageMapper.getCurrentLoanCount(userId);
        if (loanCount > 0) {
            throw new RuntimeException("대출중인 도서를 반납하시고 다시 시도해주세요.");
        }
        // 예약 취소
        myPageMapper.cancelReservations(userId);
        // 관심도서 삭제
        myPageMapper.deleteWishBooks(userId);
        // 소프트 삭제
        myPageMapper.withdrawUser(userId);
    }
}
