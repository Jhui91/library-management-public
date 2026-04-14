package org.study.librarymanagement.notice.mapper;

import org.apache.ibatis.annotations.Mapper;

import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Mapper
public interface NoticeMapper {
    void insertNotice(NoticeVO notice);
    List<NoticeVO> selectAllNotices();
    NoticeVO selectNoticeById(Long noticeId);
    void updateNotice(NoticeVO notice);
    void deleteNotice(Long noticeId);
    NoticeVO selectPrevNotice(Long noticeId);
    NoticeVO selectNextNotice(Long noticeId);
    int countNotices(String q, String category);
    List<NoticeVO> searchNotices(String q, String category, String sort, int size, int offset);
    List<NoticeVO> selectRecentNotices();
    void incrementViewCount(Long noticeId);
}