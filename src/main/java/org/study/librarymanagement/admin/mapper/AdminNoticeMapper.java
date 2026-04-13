package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.admin.vo.NoticeVO;

import java.util.List;
import java.util.Map;

@Mapper
public interface AdminNoticeMapper {
    List<NoticeVO> selectRecentNotices(int limit);
}
