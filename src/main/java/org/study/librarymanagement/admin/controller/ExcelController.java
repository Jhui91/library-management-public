package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.apache.poi.ss.usermodel.Workbook;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.study.librarymanagement.admin.service.ExcelService;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/excel")
public class ExcelController {

    private final ExcelService excelService;

    @GetMapping("/users")
    public void downloadUsers(HttpServletResponse response) throws IOException {
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition",
                "attachment; filename*=UTF-8''" + URLEncoder.encode("회원목록.xlsx", StandardCharsets.UTF_8));
        try (Workbook wb = excelService.exportUsers()) {
            wb.write(response.getOutputStream());
        }
    }

    @GetMapping("/books")
    public void downloadBooks(HttpServletResponse response) throws IOException {
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition",
                "attachment; filename*=UTF-8''" + URLEncoder.encode("도서목록.xlsx", StandardCharsets.UTF_8));
        try (Workbook wb = excelService.exportBooks()) {
            wb.write(response.getOutputStream());
        }
    }

    @PostMapping(value = "/import/users", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public Map<String, Object> importUsers(@RequestParam("file") MultipartFile file) {
        try {
            int count = excelService.importUsers(file);
            return Map.of("success", true, "message", count + "건 업데이트되었습니다.");
        } catch (Exception e) {
            return Map.of("success", false, "message", "처리 중 오류가 발생했습니다: " + e.getMessage());
        }
    }

    @PostMapping(value = "/import/books", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public Map<String, Object> importBooks(@RequestParam("file") MultipartFile file) {
        try {
            int count = excelService.importBooks(file);
            return Map.of("success", true, "message", count + "건 업데이트되었습니다.");
        } catch (Exception e) {
            return Map.of("success", false, "message", "처리 중 오류가 발생했습니다: " + e.getMessage());
        }
    }
}