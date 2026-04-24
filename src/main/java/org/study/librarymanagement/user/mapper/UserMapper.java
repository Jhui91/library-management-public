package org.study.librarymanagement.user.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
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
    UserVO findByNameAndPhone(@Param("name") String name, @Param("phone") String phone);
    int updatePassword(@Param("email") String email, @Param("passwordHash") String passwordHash);

    void updateCurrentLoanCount(@Param("userId") Long userId);
    UserVO findDeletedByEmail(String email);
    int reactivateUser(UserVO userVO);
    int updateLastLoginAt(String userId);
}
