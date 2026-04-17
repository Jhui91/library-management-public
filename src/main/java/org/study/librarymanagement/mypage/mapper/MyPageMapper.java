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
}
