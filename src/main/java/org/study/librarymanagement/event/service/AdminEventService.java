package org.study.librarymanagement.event.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.event.mapper.AdminEventMapper;
import org.study.librarymanagement.event.vo.AdminEventVO;

import java.util.List;

@Service
public class AdminEventService {
    @Autowired
    private AdminEventMapper eventMapper;

    public List<AdminEventVO> getEventList(String keyword) {
        return eventMapper.selectEventList(keyword);
    }

    public int registerEvent(AdminEventVO event) {
        return eventMapper.insertEvent(event);
    }
    public AdminEventVO getEventById(Long eventId) {
        return eventMapper.selectEventById(eventId);
    }

    public void modifyEvent(AdminEventVO eventVO) {
    }

    public void updateEvent(AdminEventVO eventVO) {
        eventMapper.updateEvent(eventVO);
    }
    public void deleteEvent(Long eventId) {
        eventMapper.deleteEvent(eventId);
    }
}