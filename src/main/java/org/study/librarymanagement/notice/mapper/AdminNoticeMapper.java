package org.study.librarymanagement.notice.mapper;

import org.apache.ibatis.annotations.Mapper;

import org.study.librarymanagement.notice.vo.AdminNoticeVO;
import java.util.List;

@Mapper
public interface AdminNoticeMapper {
    void insertNotice(AdminNoticeVO notice);
    List<AdminNoticeVO> selectAllNotices();
    AdminNoticeVO selectNoticeById(Long noticeId);
    void updateNotice(AdminNoticeVO notice);
    void deleteNotice(Long noticeId);

    List<AdminNoticeVO> searchNotices(String keyword);

    AdminNoticeVO selectPrevNotice(Long noticeId);

    AdminNoticeVO selectNextNotice(Long noticeId);

    int countNotices(String q, String category);

    List<AdminNoticeVO> searchNotices(String q, String category, String sort, int size, int offset);

    List<AdminNoticeVO> selectRecentNotices();
    void incrementViewCount(Long noticeId);
}