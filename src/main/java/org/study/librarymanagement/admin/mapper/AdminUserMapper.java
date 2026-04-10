package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;

import java.util.List;
import java.util.Map;

@Mapper
public interface AdminUserMapper {
    int countAll();
    int countNewThisMonth();
    List<Map<String, Object>> getUserCountByDayOfWeek();
}
