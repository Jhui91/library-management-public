package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.dto.RecommendedDto;
import org.study.librarymanagement.admin.mapper.AdminRecommendedMapper;


import java.util.List;

@Service
public class AdminRecommendedServiceImpl implements AdminRecommendedService {

    @Autowired
    private AdminRecommendedMapper adminRecommendedMapper;

    @Override
    public List<RecommendedDto> getRecommendedList() {
        return adminRecommendedMapper.selectRecommendedList();
    }

    @Override
    public void createRecommended(Long bookId, String recType, Integer displayOrder, Long adminId) {
        adminRecommendedMapper.insertRecommended(bookId, recType, displayOrder, adminId);
    }

    @Override
    public void updateRecommended(Long recId, Integer displayOrder, Integer isActive) {
        adminRecommendedMapper.updateRecommended(recId, displayOrder, isActive);
    }

    @Override
    @Transactional
    public void refreshNewRecommended(Long adminId) {
        adminRecommendedMapper.deleteByRecType("new");
        adminRecommendedMapper.insertLatestBooksAsRecommended("new", adminId);
    }

    @Override
    public List<RecommendedDto> searchBooks(String keyword) {
        return adminRecommendedMapper.searchBooks(keyword);
    }

    @Override
    public void saveRecommended(String recType, List<Long> bookId, Long adminId) {
        adminRecommendedMapper.deleteByRecType(recType);
        if (bookId == null || bookId.isEmpty()) {
            return;
        }

        int order = 1;
        for (Long bookIds : bookId) {
            adminRecommendedMapper.insertRecommended(bookIds, recType, order, adminId);
            order++;
        }
    }


}
