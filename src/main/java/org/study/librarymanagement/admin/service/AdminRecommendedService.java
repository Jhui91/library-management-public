package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.RecommendedDto;

import java.util.List;

public interface AdminRecommendedService {

    List<RecommendedDto> getRecommendedList();

    void createRecommended(Long bookId, String recType, Integer displayOrder, Long adminId);

    void updateRecommended(Long recId, Integer displayOrder, Integer isActive);

    void refreshNewRecommended();

    List<RecommendedDto> searchBooks(String keyword);
}
