package org.study.librarymanagement.event.service;


import org.study.librarymanagement.event.vo.EventVO;

import java.util.List;
import java.util.Map;

public interface EventService {
    List<EventVO> selectEventList(Map<String, Object> params);
    int selectEventCount(Map<String, Object> params);
    EventVO selectEventDetail(Long eventId);
    List<EventVO> selectRecentEvents();

    List<EventVO> selectAdminEventList(Map<String, Object> params);
    int selectAdminEventCount(Map<String, Object> params);
    EventVO selectEventForEdit(Long eventId);
    int insertEvent(EventVO eventVO, String uploadPath);
    int updateEvent(EventVO eventVO, String uploadPath);
    int deleteEvent(Long eventId);
}
