package org.study.librarymanagement.keyword.mapper;

import org.apache.ibatis.annotations.Mapper;
import java.util.List;

@Mapper
public interface KeywordMapper {
    void upsert(String keyword);
    List<String> findTop10();
}