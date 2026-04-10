package org.study.librarymanagement.admin.service;

import java.util.List;
import java.util.Map;

public interface EventService {
    List<Map<String, Object>> getRecentNotices(int limit);
}
