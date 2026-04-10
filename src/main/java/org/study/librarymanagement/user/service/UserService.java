package org.study.librarymanagement.user.service;

import org.study.librarymanagement.user.vo.UserVO;

public interface UserService {
    UserVO getUserDetail(UserVO userVO);
    int getUserJoinOK(UserVO userVO);
    UserVO findByPhoneNumber(String phone);
    void updateKakaoInfo(UserVO userVO);
    void getUserSnsJoinOK(UserVO userVO);
}
