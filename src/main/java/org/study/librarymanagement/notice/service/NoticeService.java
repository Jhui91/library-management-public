package org.study.librarymanagement.notice.service;

import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

public interface NoticeService {
    void insertNotice(NoticeVO notice);
    List<NoticeVO> getAllNotices();
    NoticeVO getNoticeById(Long noticeId);
    void updateNotice(NoticeVO notice);
    void deleteNotice(Long noticeId);
    NoticeVO getPrevNotice(Long noticeId);
    NoticeVO getNextNotice(Long noticeId);
    int countNotices(String q, String category);
    List<NoticeVO> searchNotices(String q, String category, String sort, int size, int offset);
    List<NoticeVO> getRecentNotices();
    void incrementViewCount(Long noticeId);
}