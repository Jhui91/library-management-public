package org.study.librarymanagement.admin.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.AdminUserSearchRequest;
import org.study.librarymanagement.admin.mapper.AdminUserMapper;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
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

    @Override
    public List<Map<String, Object>> getUserCountByGrade() {
        return adminUserMapper.getUserCountByGrade();
    }

    @Override
    public void updateUser(String userId, Map<String, String> form) {
        form.put("userId", userId);
        adminUserMapper.updateUser(form);
    }

    @Override
    public Map<String, Object> getUserList(AdminUserSearchRequest req) {
        List<Map<String, Object>> list = adminUserMapper.findUsers(req);
        int total = adminUserMapper.countUsers(req);
        int totalPages = (int) Math.ceil((double) total / req.getSize());

        Map<String, Object> result = new HashMap<>();
        result.put("userList",    list);
        result.put("totalCount",  total);
        result.put("totalPages",  totalPages);
        result.put("currentPage", req.getPage());
        return result;
    }

    @Override
    public void changeUserStatus(String userId, String status) {
        adminUserMapper.updateUserStatus(userId, status, 0);
    }

    @Override
    public void withdrawUser(String userId) {
        int activeLoans = adminUserMapper.countActiveLoans(userId);
        log.info("activeLoans: {}", activeLoans);
        if (activeLoans > 0) {
            throw new IllegalStateException("대출 중인 도서가 " + activeLoans + "권 있어 탈퇴 처리할 수 없습니다.");
        }
        adminUserMapper.cancelReservations(userId);  // 예약 취소
        adminUserMapper.cancelWishlist(userId);       // 관심도서 삭제
        adminUserMapper.updateUserStatus(userId, "withdrawn", 1); // 탈퇴 처리
    }

    @Override
    public List<Map<String, Object>> getAllUsersForExcel() {
        return adminUserMapper.findAllUsersForExcel();
    }

    @Override
    public void updateUserFromExcel(Map<String, Object> params) {
        adminUserMapper.updateUserFromExcel(params);
    }
}
