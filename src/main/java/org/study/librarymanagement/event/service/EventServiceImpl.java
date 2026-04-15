package org.study.librarymanagement.event.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.event.mapper.EventMapper;
import org.study.librarymanagement.event.vo.EventVO;

import java.io.File;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Slf4j
@Service
public class EventServiceImpl implements EventService {

    @Autowired
    private EventMapper eventMapper;

    @Override
    public List<EventVO> selectEventList(Map<String, Object> params) {
        return eventMapper.selectEventList(params);
    }

    @Override
    public int selectEventCount(Map<String, Object> params) {
        return eventMapper.selectEventCount(params);
    }

    @Override
    public EventVO selectEventDetail(Long eventId) {
        EventVO event = eventMapper.selectEventDetail(eventId);
        if (event != null) {
            eventMapper.updateViewCount(eventId);
        }
        return event;
    }

    @Override
    public List<EventVO> selectRecentEvents() {
        return eventMapper.selectRecentEvents();
    }

    @Override
    public List<EventVO> selectAdminEventList(Map<String, Object> params) {
        return eventMapper.selectAdminEventList(params);
    }

    @Override
    public int selectAdminEventCount(Map<String, Object> params) {
        return eventMapper.selectAdminEventCount(params);
    }

    @Override
    public EventVO selectEventForEdit(Long eventId) {
        return eventMapper.selectEventForEdit(eventId);
    }

    @Override
    public int insertEvent(EventVO eventVO, String uploadPath) {

        if (eventVO.getPosterImageFile() != null
                && !eventVO.getPosterImageFile().isEmpty()) {
            try {
                String oriName  = eventVO.getPosterImageFile().getOriginalFilename();
                String uuid     = UUID.randomUUID().toString();
                String saveName = uuid + "_" + oriName;

                String fullPath = System.getProperty("user.dir")
                        .replace("\\", "/") + "/" + uploadPath;
                File dir = new File(fullPath);
                if (!dir.exists()) { dir.mkdirs(); }

                eventVO.getPosterImageFile().transferTo(new File(dir, saveName));
                eventVO.setPosterImage(saveName);   // 파일명만 DB에 저장

            } catch (Exception e) {
                log.error("포스터 업로드 오류: {}", e.getMessage());
                eventVO.setPosterImage("");
            }
        } else {
            eventVO.setPosterImage("");
        }

        return eventMapper.insertEvent(eventVO);
    }

    @Override
    public int updateEvent(EventVO eventVO, String uploadPath) {

        if (eventVO.getPosterImageFile() != null
                && !eventVO.getPosterImageFile().isEmpty()) {
            try {
                String oriName  = eventVO.getPosterImageFile().getOriginalFilename();
                String uuid     = UUID.randomUUID().toString();
                String saveName = uuid + "_" + oriName;

                String fullPath = System.getProperty("user.dir")
                        .replace("\\", "/") + "/" + uploadPath;
                File dir = new File(fullPath);
                if (!dir.exists()) { dir.mkdirs(); }

                eventVO.getPosterImageFile().transferTo(new File(dir, saveName));
                eventVO.setPosterImage(saveName);   // 새 파일명으로 UPDATE

            } catch (Exception e) {
                log.error("포스터 수정 업로드 오류: {}", e.getMessage());
                eventVO.setPosterImage(null);
            }
        } else {
            // 새 파일 없으면 기존 이미지 유지
            eventVO.setPosterImage(null);
        }

        return eventMapper.updateEvent(eventVO);
    }

    // 이벤트 삭제
    @Override
    public int deleteEvent(Long eventId) {
        return eventMapper.deleteEvent(eventId);
    }
}
