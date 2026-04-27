package org.study.librarymanagement.user.service;

import org.study.librarymanagement.user.vo.UserVO;

public interface UserService {
    UserVO getUserDetail(UserVO userVO);
    int getUserJoinOK(UserVO userVO);
    UserVO findByPhoneNumber(String phone);
    void updateSnsInfo(UserVO userVO);
    void getUserSnsJoinOK(UserVO userVO);
    boolean checkEmail(String email);
    UserVO findByNameAndPhone(String name, String phone);
    void sendTempPassword(String name, String phone, String email);
    UserVO findDeletedByEmail(String email);
    void reactivateUser(UserVO userVO);
    void updateLastLoginAt(String userId);
}
