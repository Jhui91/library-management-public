package org.study.librarymanagement.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.vo.booksVO;

import java.util.List;

@Mapper
public interface BookMapper {
    int countAll();
    int countNewThisMonth();
    List<booksVO> getRecentBooks(int limit);
}
