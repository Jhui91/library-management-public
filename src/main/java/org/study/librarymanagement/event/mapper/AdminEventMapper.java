package org.study.librarymanagement.event.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.event.vo.AdminEventVO;

import java.util.List;

@Mapper
public interface AdminEventMapper {
    List<AdminEventVO> selectEventList(@Param("keyword") String keyword);
    int insertEvent(AdminEventVO event);
    AdminEventVO selectEventById(Long eventId);  // ← 이미 있음 ✅
    int updateEvent(AdminEventVO event);
    int deleteEvent(Long eventId);

}