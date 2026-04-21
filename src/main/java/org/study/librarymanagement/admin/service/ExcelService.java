package org.study.librarymanagement.admin.service;

import org.apache.poi.ss.usermodel.Workbook;
import org.springframework.web.multipart.MultipartFile;

public interface ExcelService {
    Workbook exportUsers();
    Workbook exportBooks();
    int importUsers(MultipartFile file) throws Exception;
    int importBooks(MultipartFile file) throws Exception;
}