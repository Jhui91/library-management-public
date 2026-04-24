package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.AdminUserSearchRequest;

import java.util.List;
import java.util.Map;

public interface AdminUserService {
    int getTotalUserCount();
    int getNewUserCountThisMonth();
    List<Map<String, Object>> getUserCountByDayOfWeek();

    List<Map<String, Object>> getUserCountByGrade();
    void updateUser(String userId, Map<String, String> form);
    Map<String, Object> getUserList(AdminUserSearchRequest req);
    void changeUserStatus(String userId, String status);
    void withdrawUser(String userId);
    List<Map<String, Object>> getAllUsersForExcel();
    void updateUserFromExcel(Map<String, Object> params);
}
