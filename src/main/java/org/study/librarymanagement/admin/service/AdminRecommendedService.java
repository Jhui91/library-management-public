package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.RecommendedDto;

import java.util.List;

public interface AdminRecommendedService {

    List<RecommendedDto> getRecommendedList();

    List<RecommendedDto> getByType(String recType);

    void createRecommended(Long bookId, String recType, Integer displayOrder, Long adminId);

    void updateRecommended(Long recId, Integer displayOrder, Integer isActive);

    void refreshNewRecommended(Long adminId);

    List<RecommendedDto> searchBooks(String keyword);

    void saveRecommended(String recType, List<Long> bookIds, Long adminId);
}

