package org.study.librarymanagement.notice.service;

import org.jspecify.annotations.Nullable;
import org.study.librarymanagement.notice.vo.AdminNoticeVO;

import java.util.List;

public interface AdminNoticeService {
    void insertNotice(AdminNoticeVO notice);
    List<AdminNoticeVO> getAllNotices();
    AdminNoticeVO getNoticeById(Long noticeId);
    void updateNotice(AdminNoticeVO notice);
    void deleteNotice(Long noticeId);

    List<AdminNoticeVO> searchNotices(String q);
    AdminNoticeVO getPrevNotice(Long noticeId);
    AdminNoticeVO getNextNotice(Long noticeId);
    int countNotices(String q, String category);

    List<AdminNoticeVO> searchNotices(String q, String category, String sort, int size, int offset);

    List<AdminNoticeVO> getRecentNotices();
    void incrementViewCount(Long noticeId);
}