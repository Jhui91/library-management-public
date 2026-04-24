package org.study.librarymanagement.mypage.service;

import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.user.dto.UpdateProfileRequest;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;

public interface MyPageService {
    int getCountLoan(UserVO uvo);
    int getCountReserve(UserVO uvo);
    int getCountWish(UserVO uvo);
    int getCountRequest(UserVO uvo);
    List<BookDto> getRecentLoans(UserVO uvo);
    void updateProfile(String userId, UpdateProfileRequest form);
    void withdraw(String userId);
}
