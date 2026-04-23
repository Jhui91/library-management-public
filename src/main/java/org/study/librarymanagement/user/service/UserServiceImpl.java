package org.study.librarymanagement.user.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.user.mapper.UserMapper;
import org.study.librarymanagement.user.vo.UserVO;

@Service
public class UserServiceImpl implements UserService {
    @Autowired
    private UserMapper userMapper;

    @Override
    public UserVO getUserDetail(UserVO userVO) {
        return userMapper.getUserDetail(userVO);
    }

    @Override
    public int getUserJoinOK(UserVO userVO) {
        return userMapper.getUserJoinOK(userVO);
    }

    @Override
    public UserVO findByPhoneNumber(String phone) {
        return userMapper.findByPhoneNumber(phone);
    }

    @Override
    public void updateSnsInfo(UserVO userVO) {
        userMapper.updateSnsInfo(userVO);
    }

    @Override
    public void getUserSnsJoinOK(UserVO userVO) {
        userMapper.getUserSnsJoinOK(userVO);
    }

    @Override
    public boolean checkEmail(String email) {
        return userMapper.checkEmail(email) == 0;
    }

    @Override
    public UserVO findByNameAndPhone(String name, String phone) {
        return userMapper.findByNameAndPhone(name, phone);
    }
}
