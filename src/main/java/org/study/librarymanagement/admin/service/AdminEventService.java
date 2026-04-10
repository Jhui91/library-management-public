package org.study.librarymanagement.admin.service;

import java.util.List;
import java.util.Map;

public interface AdminEventService {
    List<Map<String, Object>> getRecentNotices(int limit);
}
