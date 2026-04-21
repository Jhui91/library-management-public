package org.study.librarymanagement.admin.service;

import lombok.RequiredArgsConstructor;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.study.librarymanagement.admin.mapper.AdminUserMapper;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class ExcelServiceImpl implements ExcelService {

    private final AdminUserMapper adminUserMapper;
    private final BookMapper bookMapper;

    // ── 회원 내보내기 ─────────────────────────────────────────────────────────
    @Override
    public Workbook exportUsers() {
        List<Map<String, Object>> users = adminUserMapper.findAllUsersForExcel();
        Workbook wb = new XSSFWorkbook();
        Sheet sheet = wb.createSheet("회원목록");

        String[] headers = {"user_id", "이름", "이메일", "역할", "등급", "상태", "전화번호", "현재대출수", "가입일"};
        Row hRow = sheet.createRow(0);
        CellStyle hStyle = headerStyle(wb);
        for (int i = 0; i < headers.length; i++) {
            Cell c = hRow.createCell(i);
            c.setCellValue(headers[i]);
            c.setCellStyle(hStyle);
        }

        int rowIdx = 1;
        for (Map<String, Object> u : users) {
            Row row = sheet.createRow(rowIdx++);
            row.createCell(0).setCellValue(str(u.get("userId")));
            row.createCell(1).setCellValue(str(u.get("name")));
            row.createCell(2).setCellValue(str(u.get("email")));
            row.createCell(3).setCellValue(str(u.get("role")));
            row.createCell(4).setCellValue(str(u.get("grade")));
            row.createCell(5).setCellValue(str(u.get("status")));
            row.createCell(6).setCellValue(str(u.get("phone")));
            row.createCell(7).setCellValue(str(u.get("currentLoanCount")));
            row.createCell(8).setCellValue(str(u.get("createdAt")));
        }

        for (int i = 0; i < headers.length; i++) sheet.autoSizeColumn(i);
        return wb;
    }

    // ── 도서 내보내기 ─────────────────────────────────────────────────────────
    @Override
    public Workbook exportBooks() {
        List<Book> books = bookMapper.findAllBooksForExcel();
        Workbook wb = new XSSFWorkbook();
        Sheet sheet = wb.createSheet("도서목록");

        String[] headers = {"book_id","제목","저자","발행처","ISBN","발행년도","청구기호","소장처","카테고리","상태","총권수","가능권수"};
        Row hRow = sheet.createRow(0);
        CellStyle hStyle = headerStyle(wb);
        for (int i = 0; i < headers.length; i++) {
            Cell c = hRow.createCell(i);
            c.setCellValue(headers[i]);
            c.setCellStyle(hStyle);
        }

        int rowIdx = 1;
        for (Book b : books) {
            Row row = sheet.createRow(rowIdx++);
            row.createCell(0).setCellValue(b.getBookId() != null ? b.getBookId() : 0);
            row.createCell(1).setCellValue(safe(b.getTitle()));
            row.createCell(2).setCellValue(safe(b.getAuthor()));
            row.createCell(3).setCellValue(safe(b.getPublisher()));
            row.createCell(4).setCellValue(safe(b.getIsbn()));
            row.createCell(5).setCellValue(safe(b.getPubdate()));
            row.createCell(6).setCellValue(safe(b.getCallNumber()));
            row.createCell(7).setCellValue(safe(b.getLocation()));
            row.createCell(8).setCellValue(safe(b.getCategory()));
            row.createCell(9).setCellValue(safe(b.getStatus()));
            row.createCell(10).setCellValue(b.getTotalCopies() != null ? b.getTotalCopies() : 0);
            row.createCell(11).setCellValue(b.getAvailableCopies() != null ? b.getAvailableCopies() : 0);
        }

        for (int i = 0; i < headers.length; i++) sheet.autoSizeColumn(i);
        return wb;
    }

    // ── 회원 가져오기 ─────────────────────────────────────────────────────────
    // 수정 가능 컬럼: 등급(D), 상태(E) — user_id(A)로 식별
    @Override
    public int importUsers(MultipartFile file) throws Exception {
        int updated = 0;
        try (Workbook wb = new XSSFWorkbook(file.getInputStream())) {
            Sheet sheet = wb.getSheetAt(0);
            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;
                String userId = cellStr(row.getCell(0));
                String grade  = cellStr(row.getCell(4));
                String status = cellStr(row.getCell(5));
                if (userId.isBlank()) continue;
                adminUserMapper.updateUserFromExcel(userId, grade, status);
                updated++;
            }
        }
        return updated;
    }

    // ── 도서 가져오기 ─────────────────────────────────────────────────────────
    // 수정 가능 컬럼: 청구기호(F), 소장처(G), 카테고리(H), 상태(I), 총권수(J), 가능권수(K)
    // book_id(A)로 식별
    @Override
    public int importBooks(MultipartFile file) throws Exception {
        int updated = 0;
        try (Workbook wb = new XSSFWorkbook(file.getInputStream())) {
            Sheet sheet = wb.getSheetAt(0);
            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;
                String idStr = cellStr(row.getCell(0));
                if (idStr.isBlank()) continue;
                long bookId;
                try { bookId = (long) Double.parseDouble(idStr); } catch (NumberFormatException e) { continue; }

                Book b = new Book();
                b.setBookId(bookId);
                b.setCallNumber(cellStr(row.getCell(6)));
                b.setLocation(cellStr(row.getCell(7)));
                b.setCategory(cellStr(row.getCell(8)));
                b.setStatus(cellStr(row.getCell(9)));
                String tc = cellStr(row.getCell(10));
                String ac = cellStr(row.getCell(11));
                b.setTotalCopies(tc.isBlank() ? null : (int) Double.parseDouble(tc));
                b.setAvailableCopies(ac.isBlank() ? null : (int) Double.parseDouble(ac));
                bookMapper.updateBookFromExcel(b);
                updated++;
            }
        }
        return updated;
    }

    // ── 헬퍼 ─────────────────────────────────────────────────────────────────
    private CellStyle headerStyle(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        Font f = wb.createFont();
        f.setBold(true);
        s.setFont(f);
        s.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
        s.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        return s;
    }

    private String cellStr(Cell cell) {
        if (cell == null) return "";
        return switch (cell.getCellType()) {
            case STRING  -> cell.getStringCellValue().trim();
            case NUMERIC -> String.valueOf((long) cell.getNumericCellValue());
            case BOOLEAN -> String.valueOf(cell.getBooleanCellValue());
            default      -> "";
        };
    }

    private String str(Object o) { return o != null ? o.toString() : ""; }
    private String safe(String s) { return s != null ? s : ""; }
}