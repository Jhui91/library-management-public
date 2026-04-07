package org.study.librarymanagement.user.service;

import org.springframework.beans.factory.annotation.Autowired;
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
}
