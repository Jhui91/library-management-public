package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.AdminUserMapper;

import java.util.List;
import java.util.Map;

@Service
public class AdminUserServiceImpl implements AdminUserService {

    @Autowired
    private AdminUserMapper userMapper;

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
