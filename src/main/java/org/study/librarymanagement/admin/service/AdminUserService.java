package org.study.librarymanagement.admin.service;

import java.util.List;
import java.util.Map;

public interface AdminUserService {
    int getTotalUserCount();
    int getNewUserCountThisMonth();
    List<Map<String, Object>> getUserCountByDayOfWeek();
}
