package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.vo.NoticeVO;

import java.util.List;
import java.util.Map;

public interface AdminNoticeService {
    List<NoticeVO> getRecentNotices(int limit);
}
