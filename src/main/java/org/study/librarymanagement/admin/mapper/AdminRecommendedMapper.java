package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.dto.RecommendedDto;

import java.util.List;

@Mapper
public interface AdminRecommendedMapper {

    List<RecommendedDto> selectRecommendedList();

    List<RecommendedDto> selectByType(@Param("recType") String recType);

    void insertRecommended(@Param("bookId") Long bookId, @Param("recType") String recType, @Param("displayOrder") Integer displayOrder, @Param("adminId") Long adminId);

    void updateRecommended(@Param("recId") Long recId, @Param("displayOrder") Integer displayOrder, @Param("isActive") Integer isActive);

    void deleteByRecType(@Param("recType") String recType);

    void insertLatestBooksAsRecommended(@Param("recType") String recType,
                                        @Param("adminId") Long adminId);

    List<RecommendedDto> searchBooks(@Param("keyword") String keyword);
}
