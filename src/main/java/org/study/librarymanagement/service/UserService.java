package org.study.librarymanagement.service;

import java.util.List;
import java.util.Map;

public interface UserService {
    int getTotalUserCount();
    int getNewUserCountThisMonth();
    List<Map<String, Object>> getUserCountByDayOfWeek();
}
