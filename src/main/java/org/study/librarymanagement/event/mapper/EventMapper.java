package org.study.librarymanagement.event.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.event.vo.EventVO;

import java.util.List;
import java.util.Map;

@Mapper
public interface EventMapper {
    List<EventVO> selectEventList(Map<String, Object> params);
    int selectEventCount(Map<String, Object> params);
    EventVO selectEventDetail(@Param("eventId") Long eventId);
    void updateViewCount(@Param("eventId") Long eventId);
    List<EventVO> selectRecentEvents();

    /* 관리자 */
    List<EventVO> selectAdminEventList(Map<String, Object> params);
    int selectAdminEventCount(Map<String, Object> params);
    EventVO selectEventForEdit(@Param("eventId") Long eventId);
    int insertEvent(EventVO eventVO);
    int updateEvent(EventVO eventVO);
    int deleteEvent(@Param("eventId") Long eventId);
}
