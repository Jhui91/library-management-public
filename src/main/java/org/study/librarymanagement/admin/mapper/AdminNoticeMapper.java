package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Mapper
public interface AdminNoticeMapper {
    List<NoticeVO> selectRecentNotices(int limit);
}
