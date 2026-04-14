package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

public interface AdminNoticeService {
    List<NoticeVO> getRecentNotices(int limit);
}
