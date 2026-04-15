package org.study.librarymanagement.mypage.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.mypage.mapper.ProfileMapper;
import org.study.librarymanagement.mypage.vo.ProfileVO;

import java.util.List;

@Service
public class ProfileServiceImpl implements ProfileService {
    @Autowired
    private ProfileMapper profileMapper;
    @Override
    public List<ProfileVO> getProfileList(String user_id) {
        return profileMapper.getProfileList(user_id);
    }
}
