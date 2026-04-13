package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;

import java.util.List;
import java.util.Map;

@Mapper
public interface AdminEventMapper {
    List<Map<String, Object>> selectRecentNotices(int limit);
}
