package org.study.librarymanagement.mypage.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;

@Mapper
public interface MyPageMapper {
    int getCountLoan(UserVO uvo);
    int getCountReserve(UserVO uvo);
    int getCountWish(UserVO uvo);
    int getCountRequest(UserVO uvo);
    List<BookDto> getRecentLoans(UserVO uvo);
    UserVO findById(String userId);
    int updateUser(UserVO user);
    // 대출 중 확인
    int getCurrentLoanCount(String userId);
    // 예약 취소
    int cancelReservations(String userId);
    // 관심도서 삭제
    int deleteWishBooks(String userId);
    // 회원 소프트 삭제
    int withdrawUser(String userId);
}
