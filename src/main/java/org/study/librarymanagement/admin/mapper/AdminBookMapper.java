package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.admin.vo.booksVO;

import java.util.List;

@Mapper
public interface AdminBookMapper {
    int countAll();
    int countNewThisMonth();
    List<booksVO> getRecentBooks(int limit);
}
