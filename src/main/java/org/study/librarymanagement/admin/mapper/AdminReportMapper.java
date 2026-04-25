package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.dto.ReportDto;
import org.study.librarymanagement.admin.vo.absence_reportsVO;

import java.util.List;

@Mapper
public interface AdminReportMapper {
    List<ReportDto> selectReportList(@Param("status") String status);

    void updateApproved(@Param("reportId") String reportId,
                        @Param("approveNote") String approveNote,
                        @Param("adminUserId") String adminUserId);

    void updateRejected(@Param("reportId") String reportId,
                        @Param("rejectReason") String rejectReason,
                        @Param("adminUserId") String adminUserId);

    void updateBookLost(@Param("reportId") String reportId);

    Long findUserIdByReportId(@Param("reportId") String reportId);
}
