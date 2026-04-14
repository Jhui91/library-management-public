package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.AdminNoticeMapper;
import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Service
public class AdminNoticeServiceImpl implements AdminNoticeService {

    @Autowired
    private AdminNoticeMapper adminNoticeMapper;

    @Override
    public List<NoticeVO> getRecentNotices(int limit) {
        return adminNoticeMapper.selectRecentNotices(limit);
    }
}
