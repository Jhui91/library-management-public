package org.study.librarymanagement.notice.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.notice.mapper.AdminNoticeMapper;
import org.study.librarymanagement.notice.vo.AdminNoticeVO;

import java.util.List;

@Service
public class AdminNoticeServiceImpl implements AdminNoticeService {

    @Autowired
    private AdminNoticeMapper adminNoticeMapper;

    @Override
    public void insertNotice(AdminNoticeVO notice) {
        adminNoticeMapper.insertNotice(notice);
    }

    @Override
    public List<AdminNoticeVO> getAllNotices() {
        return adminNoticeMapper.selectAllNotices();
    }

    @Override
    public AdminNoticeVO getNoticeById(Long noticeId) {
        return adminNoticeMapper.selectNoticeById(noticeId);
    }

    @Override
    public void updateNotice(AdminNoticeVO notice) {
        adminNoticeMapper.updateNotice(notice);
    }

    @Override
    public void deleteNotice(Long noticeId) {
        adminNoticeMapper.deleteNotice(noticeId);
    }

    @Override
    public List<AdminNoticeVO> searchNotices(String keyword) {
        return adminNoticeMapper.searchNotices(keyword);
    }

    @Override
    public AdminNoticeVO getPrevNotice(Long noticeId) {
        return adminNoticeMapper.selectPrevNotice(noticeId);
    }

    @Override
    public AdminNoticeVO getNextNotice(Long noticeId) {
        return adminNoticeMapper.selectNextNotice(noticeId);
    }

    @Override
    public int countNotices(String q, String category) {
        return adminNoticeMapper.countNotices(q, category);
    }

    @Override
    public List<AdminNoticeVO> searchNotices(String q, String category, String sort, int size, int offset) {
        return adminNoticeMapper.searchNotices(q, category, sort, size, offset);
    }

    @Override
    public List<AdminNoticeVO> getRecentNotices() {
        return adminNoticeMapper.selectRecentNotices();
    }

    @Override
    public void incrementViewCount(Long noticeId) {
        adminNoticeMapper.incrementViewCount(noticeId);
    }
}