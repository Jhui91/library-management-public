package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.dto.RequestDto;
import org.study.librarymanagement.book.entity.Book;

import java.util.List;

@Mapper
public interface AdminRequestMapper {
    int countPendingRequests();


    List<RequestDto> selectRequestList(@Param("status") String status,
                                       @Param("keyword") String keyword);

    void updateApproved(@Param("requestId") Long requestId,
                        @Param("adminNote") String adminNote,
                        @Param("adminUserId") Long adminUserId);

    void updateRejected(@Param("requestId") Long requestId,
                        @Param("adminNote") String adminNote,
                        @Param("adminUserId") Long adminUserId);

    void updateOrdered(@Param("requestId") Long requestId,
                       @Param("adminUserId") Long adminUserId);

    void updateCompleted(@Param("requestId") Long requestId,
                         @Param("linkedBookId") Long linkedBookId,
                         @Param("adminUserId") Long adminUserId);

    Book getBookInfo(@Param("requestId") Long requestId);

    Long findUserIdByRequestId(@Param("requestId") Long requestId);
}
