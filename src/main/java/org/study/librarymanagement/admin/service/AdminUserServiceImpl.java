package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.AdminUserMapper;

import java.util.List;
import java.util.Map;

@Service
public class AdminUserServiceImpl implements AdminUserService {

    @Autowired
    private AdminUserMapper adminUserMapper;

    @Override
    public int getTotalUserCount() {
        return adminUserMapper.countAll();
    }

    @Override
    public int getNewUserCountThisMonth() {
        return adminUserMapper.countNewThisMonth();
    }

    @Override
    public List<Map<String, Object>> getUserCountByDayOfWeek() {
        return adminUserMapper.getUserCountByDayOfWeek();
    }
}
