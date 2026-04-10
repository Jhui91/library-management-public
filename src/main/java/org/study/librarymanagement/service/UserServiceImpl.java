package org.study.librarymanagement.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.mapper.UserMapper;

import java.util.List;
import java.util.Map;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public int getTotalUserCount() {
        return userMapper.countAll();
    }

    @Override
    public int getNewUserCountThisMonth() {
        return userMapper.countNewThisMonth();
    }

    @Override
    public List<Map<String, Object>> getUserCountByDayOfWeek() {
        return userMapper.getUserCountByDayOfWeek();
    }
}
