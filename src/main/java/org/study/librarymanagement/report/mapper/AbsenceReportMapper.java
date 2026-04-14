package org.study.librarymanagement.report.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.report.entity.AbsenceReport;

@Mapper
public interface AbsenceReportMapper {

    void insertReport(@Param("userId") Long userId,
                      @Param("bookId") Long bookId,
                      @Param("memo") String memo);

    AbsenceReport findLatestByBookId(Long bookId);
}