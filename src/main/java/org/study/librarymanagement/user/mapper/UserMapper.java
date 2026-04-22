package org.study.librarymanagement.user.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.user.vo.UserVO;

@Mapper
public interface UserMapper {
    UserVO getUserDetail(UserVO userVO);
    int getUserJoinOK(UserVO userVO);
    UserVO findByPhoneNumber(String phone);
    void updateSnsInfo(UserVO userVO);
    void getUserSnsJoinOK(UserVO userVO);
    int checkEmail(String email);
    String findGradeByUserId(Long userId);
}
