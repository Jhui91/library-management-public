package org.study.librarymanagement.mypage.service;

import org.study.librarymanagement.user.vo.UserVO;

public interface ProfileService {
    UserVO getProfileList(String user_id);
}
