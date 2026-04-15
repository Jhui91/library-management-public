package org.study.librarymanagement.mypage.service;

import org.study.librarymanagement.mypage.vo.ProfileVO;

import java.util.List;

public interface ProfileService {
    List<ProfileVO> getProfileList(String user_id);
}
