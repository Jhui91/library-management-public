package org.study.librarymanagement.report.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.report.entity.AbsenceReport;

import java.util.List;

@Mapper
public interface AbsenceReportMapper {

    void insertReport(@Param("userId") Long userId,
                      @Param("bookId") Long bookId,
                      @Param("memo") String memo);

    AbsenceReport findLatestByBookId(Long bookId);

    AbsenceReport findLatestByUserAndBook(@Param("userId") Long userId,
                                          @Param("bookId") Long bookId);

    List<AbsenceReport> findMyReports(@Param("userId") Long userId);
}