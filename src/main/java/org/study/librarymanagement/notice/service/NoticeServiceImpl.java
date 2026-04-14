package org.study.librarymanagement.notice.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.notice.mapper.NoticeMapper;
import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class NoticeServiceImpl implements NoticeService {

    private final NoticeMapper noticeMapper;

    @Override
    public void insertNotice(NoticeVO notice) {
        noticeMapper.insertNotice(notice);
    }

    @Override
    public List<NoticeVO> getAllNotices() {
        return noticeMapper.selectAllNotices();
    }

    @Override
    public NoticeVO getNoticeById(Long noticeId) {
        return noticeMapper.selectNoticeById(noticeId);
    }

    @Override
    public void updateNotice(NoticeVO notice) {
        noticeMapper.updateNotice(notice);
    }

    @Override
    public void deleteNotice(Long noticeId) {
        noticeMapper.deleteNotice(noticeId);
    }

    @Override
    public NoticeVO getPrevNotice(Long noticeId) {
        return noticeMapper.selectPrevNotice(noticeId);
    }

    @Override
    public NoticeVO getNextNotice(Long noticeId) {
        return noticeMapper.selectNextNotice(noticeId);
    }

    @Override
    public int countNotices(String q, String category) {
        return noticeMapper.countNotices(q, category);
    }

    @Override
    public List<NoticeVO> searchNotices(String q, String category, String sort, int size, int offset) {
        return noticeMapper.searchNotices(q, category, sort, size, offset);
    }

    @Override
    public List<NoticeVO> getRecentNotices() {
        return noticeMapper.selectRecentNotices();
    }

    @Override
    public void incrementViewCount(Long noticeId) {
        noticeMapper.incrementViewCount(noticeId);
    }
}