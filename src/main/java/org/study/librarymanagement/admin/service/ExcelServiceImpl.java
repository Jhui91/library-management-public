package org.study.librarymanagement.admin.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.ss.util.CellRangeAddressList;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.user.mapper.UserMapper;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class ExcelServiceImpl implements ExcelService {

    private final AdminUserService adminUserService;
    private final BookMapper bookMapper;
    private final UserMapper userMapper;
    private final AdminNotificationService adminNotificationService;

    // ── 회원 내보내기 ─────────────────────────────────────────────────────────
    @Override
    public Workbook exportUsers() {
        List<Map<String, Object>> users = adminUserService.getAllUsersForExcel();
        Workbook wb = new XSSFWorkbook();
        Sheet sheet = wb.createSheet("회원목록");

        String[] headers = {
                "user_id", "이름", "이메일", "전화번호", "주소",
                "role", "status", "grade", "현재대출수", "sns_provider",
                "terms_agreed", "privacy_agreed", "삭제여부", "가입일"
        };
        Row hRow = sheet.createRow(0);
        CellStyle hStyle = headerStyle(wb);
        for (int i = 0; i < headers.length; i++) {
            Cell c = hRow.createCell(i);
            c.setCellValue(headers[i]);
            c.setCellStyle(hStyle);
        }

        // 엑셀 데이터 유효성 검사
        setupValidation(sheet, 5, new String[]{"guest", "member", "admin"}, true);
        setupValidation(sheet, 6, new String[]{"active", "dormant", "suspended", "withdrawn"}, true);
        setupValidation(sheet, 7, new String[]{"associate", "regular"}, true);
        setupValidation(sheet, 10, new String[]{"false", "true"}, true);
        setupValidation(sheet, 11, new String[]{"false", "true"}, true);
        setupValidation(sheet, 12, new String[]{"false", "true"}, true);

        int rowIdx = 1;
        for (Map<String, Object> u : users) {
            Row row = sheet.createRow(rowIdx++);
            row.createCell(0).setCellValue(str(u.get("userId")));
            row.createCell(1).setCellValue(maskName(str(u.get("name"))));
            row.createCell(2).setCellValue(maskEmail(str(u.get("email"))));
            row.createCell(3).setCellValue(str(u.get("phone")));
            row.createCell(4).setCellValue(str(u.get("address")));
            row.createCell(5).setCellValue(str(u.get("role")));
            row.createCell(6).setCellValue(str(u.get("status")));
            row.createCell(7).setCellValue(str(u.get("grade")));
            row.createCell(8).setCellValue(str(u.get("currentLoanCount")));
            row.createCell(9).setCellValue(str(u.get("snsProvider")));
            row.createCell(10).setCellValue(str(u.get("termsAgreed")));
            row.createCell(11).setCellValue(str(u.get("privacyAgreed")));
            row.createCell(12).setCellValue(str(u.get("isDeleted")));
            row.createCell(13).setCellValue(str(u.get("createdAt")));
        }

        for (int i = 0; i < headers.length; i++) sheet.autoSizeColumn(i);

        addUserGuideSheet(wb);
        return wb;
    }

    private String maskName(String name) {
        if (name == null || name.length() < 2) return name;
        int len = name.length();
        if (len == 2) return name.substring(0, 1) + "*";
        int mid = len / 2;
        return name.substring(0, mid) + "*" + name.substring(mid + 1);
    }

    // 마스킹 헬퍼: 이메일 (@ 앞부분 첫 두 글자 제외 전부)
    private String maskEmail(String email) {
        if (email == null || !email.contains("@")) return email;
        String[] parts = email.split("@");
        String prefix = parts[0];
        if (prefix.length() <= 2) return email;
        return prefix.substring(0, 2) + "*".repeat(prefix.length() - 2) + "@" + parts[1];
    }

    private void setupValidation(Sheet sheet, int colIdx, String[] list, boolean strict) {
        DataValidationHelper helper = sheet.getDataValidationHelper();
        DataValidationConstraint constraint = helper.createExplicitListConstraint(list);
        CellRangeAddressList addressList = new CellRangeAddressList(1, 1000, colIdx, colIdx);
        DataValidation validation = helper.createValidation(constraint, addressList);
        validation.setSuppressDropDownArrow(true);

        if (strict) {
            // 강제 조건: 목록 외의 값 입력 시 에러 박스 표출
            validation.setShowErrorBox(true);
            validation.createErrorBox("입력 오류", "목록에 있는 값만 선택 가능합니다.");
        } else {
            // 비강제 조건: 드롭다운 화살표는 보이지만, 다른 값 입력도 에러 없이 허용
            validation.setShowErrorBox(false);
        }

        sheet.addValidationData(validation);
    }

    // ── 도서 내보내기 ─────────────────────────────────────────────────────────
    @Override
    public Workbook exportBooks() {
        List<Book> books = bookMapper.findAllBooksForExcel();
        Workbook wb = new XSSFWorkbook();
        Sheet sheet = wb.createSheet("도서목록");

        String[] headers = {
                "book_id","제목","저자","출판사","출판일","ISBN",
                "카테고리","청구기호","위치","image","link","설명","자료유형",
                "상태","총권수","대출가능권수","대출횟수",
                "삭제여부","등록일"
        };

        Row hRow = sheet.createRow(0);
        CellStyle hStyle = headerStyle(wb);
        for (int i = 0; i < headers.length; i++) {
            Cell c = hRow.createCell(i);
            c.setCellValue(headers[i]);
            c.setCellStyle(hStyle);
        }

        String[] categories = {"소설", "에세이", "자기계발", "경제", "역사", "철학", "과학", "시", "컴퓨터", "예술", "아동"};
        setupValidation(sheet, 6, categories, false);

        setupValidation(sheet, 12, new String[]{"book", "ebook", "magazine", "av", "etc"}, true);
        setupValidation(sheet, 13, new String[]{"available", "borrowed", "reserved", "lost", "damaged"}, true);
        setupValidation(sheet, 17, new String[]{"0", "1"}, true);

        int rowIdx = 1;
        for (Book b : books) {
            Row row = sheet.createRow(rowIdx++);
            row.createCell(0).setCellValue(b.getBookId() != null ? b.getBookId() : 0);
            row.createCell(1).setCellValue(safe(b.getTitle()));
            row.createCell(2).setCellValue(safe(b.getAuthor()));
            row.createCell(3).setCellValue(safe(b.getPublisher()));
            row.createCell(4).setCellValue(safe(b.getPubdate()));
            row.createCell(5).setCellValue(safe(b.getIsbn()));
            row.createCell(6).setCellValue(safe(b.getCategory()));
            row.createCell(7).setCellValue(safe(b.getCallNumber()));
            row.createCell(8).setCellValue(safe(b.getLocation()));
            row.createCell(9).setCellValue(safe(b.getImage()));
            row.createCell(10).setCellValue(safe(b.getLink()));
            row.createCell(11).setCellValue(safe(b.getDescription()));
            row.createCell(12).setCellValue(safe(b.getMaterialType()));
            row.createCell(13).setCellValue(safe(b.getStatus()));
            row.createCell(14).setCellValue(b.getTotalCopies() != null ? b.getTotalCopies() : 0);
            row.createCell(15).setCellValue(b.getAvailableCopies() != null ? b.getAvailableCopies() : 0);
            row.createCell(16).setCellValue(b.getLoanCount() != null ? b.getLoanCount() : 0);
            row.createCell(17).setCellValue(b.getIsDeleted());
            row.createCell(18).setCellValue(b.getCreatedAt());
        }

        for (int i = 0; i < headers.length; i++) sheet.autoSizeColumn(i);

        addBookGuideSheet(wb);
        return wb;
    }

    // ── 회원 가져오기 ─────────────────────────────────────────────────────────
    // 수정 가능 컬럼: role, grade, status, phone, address, terms_agreed, privacy_agreed — user_id(A)로 식별
    @Override
    public int importUsers(MultipartFile file) throws Exception {
        int updated = 0;
        try (Workbook wb = new XSSFWorkbook(file.getInputStream())) {
            Sheet sheet = wb.getSheetAt(0);
            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;

                String userId = cellStr(row.getCell(0));
                if (userId.isBlank()) continue;

                String address = cellStr(row.getCell(4));
                String grade = (address != null && address.contains("서울"))
                        ? "regular" : "associate";

                String status  = cellStr(row.getCell(6));
                if ("withdrawn".equals(status)) {
                    try {
                        adminUserService.withdrawUser(userId);
                    } catch (IllegalStateException e) {
                        // 대출 중인 도서 있으면 해당 행 스킵
                    }
                    continue;
                }

                Map<String, Object> params = new HashMap<>();
                params.put("userId", userId);
                params.put("phone", cellStr(row.getCell(3)));
                params.put("address", address);
                params.put("role", cellStr(row.getCell(5)));
                params.put("status", status);
                params.put("grade", grade);
                params.put("termsAgreed", toBooleanInt(cellStr(row.getCell(10))));
                params.put("privacyAgreed", toBooleanInt(cellStr(row.getCell(11))));

                String oldGrade = null;
                try {
                    oldGrade = userMapper.findGradeByUserId(Long.parseLong(userId));
                } catch (Exception e) {
                    log.warn("엑셀 등급 조회 실패 userId={}: {}", userId, e.getMessage());
                }

                adminUserService.updateUserFromExcel(params);
                updated++;

                if (oldGrade != null && !oldGrade.equals(grade)) {
                    try {
                        adminNotificationService.sendGradeChangeNotification(userId, oldGrade, grade);
                    } catch (Exception e) {
                        log.warn("엑셀 등급 변경 알림 실패 userId={}: {}", userId, e.getMessage());
                    }
                }
            }
        }
        return updated;
    }

    private int toBooleanInt(String value) {
        if (value == null) return 0;

        value = value.trim().toLowerCase();

        return (value.equals("true") || value.equals("1") || value.equals("y")) ? 1 : 0;
    }

    // ── 도서 가져오기 ─────────────────────────────────────────────────────────
    // 수정 가능 컬럼: title, author, publisher, description, category, call_number, location, image, link, total_copies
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

                b.setTitle(cellStr(row.getCell(1)));
                b.setAuthor(cellStr(row.getCell(2)));
                b.setPublisher(cellStr(row.getCell(3)));
                b.setCategory(cellStr(row.getCell(6)));
                b.setCallNumber(cellStr(row.getCell(7)));
                b.setLocation(cellStr(row.getCell(8)));
                b.setImage(cellStr(row.getCell(9)));
                b.setLink(cellStr(row.getCell(10)));
                b.setDescription(cellStr(row.getCell(11)));
                b.setMaterialType(cellStr(row.getCell(12)));
                b.setTotalCopies(Integer.valueOf(cellStr(row.getCell(14))));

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
            default -> "";
        };
    }

    private String str(Object o) { return o != null ? o.toString() : ""; }
    private String safe(String s) { return s != null ? s : ""; }

    private void addUserGuideSheet(Workbook wb) {
        Sheet sheet = wb.createSheet("업로드 안내");

        // 열 너비
        sheet.setColumnWidth(0, 7000);   // 컬럼명
        sheet.setColumnWidth(1, 3500);   // 수정 가능
        sheet.setColumnWidth(2, 18000);  // 설명

        // 스타일 준비
        CellStyle titleStyle  = guideTitle(wb);
        CellStyle headerStyle = guideHeader(wb);
        CellStyle lockStyle   = guideLock(wb);
        CellStyle editStyle   = guideEdit(wb);
        CellStyle warnStyle   = guideWarn(wb);
        CellStyle noteStyle   = guideNote(wb);

        int r = 0;

        // 제목
        Row title = sheet.createRow(r++);
        title.setHeightInPoints(22);
        Cell tc = title.createCell(0);
        tc.setCellValue("회원 엑셀 업로드 안내");
        tc.setCellStyle(titleStyle);

        r++; // 빈 줄

        // 헤더
        Row hRow = sheet.createRow(r++);
        hRow.setHeightInPoints(18);
        createGuideCell(hRow, 0, "컬럼", headerStyle);
        createGuideCell(hRow, 1, "수정 가능", headerStyle);
        createGuideCell(hRow, 2, "수정 시 발생하는 일", headerStyle);

        // 데이터 rows
        Object[][] rows = {
                {"user_id", "불가", "식별자 — 이 값으로 회원을 찾습니다. 수정해도 무시됩니다.", lockStyle},
                {"이름 / 이메일", "불가", "개인정보 보호 — 다운로드 시 마스킹 처리됩니다. 업로드 시 무시됩니다.", lockStyle},
                {"전화번호", "가능", "회원 연락처가 즉시 변경됩니다.", editStyle},
                {"주소", "가능",  "주소가 변경됩니다.\n★ '서울' 포함 시 → grade 자동 regular\n★ '서울' 미포함 시 → grade 자동 associate", warnStyle},
                {"role", "가능",  "guest / member / admin 중 하나만 허용됩니다.\n※ admin 부여·회수 시 권한 변경에 주의하세요.", editStyle},
                {"status", "가능",  "active / dormant / suspended 변경 가능.\n⚠ withdrawn 설정 시:\n  - 대출 중 도서가 없어야만 처리됩니다.\n  - 처리 순서: 예약 취소 → 관심도서 삭제 → 계정 비활성화(is_deleted=1)\n  - 대출 중이면 해당 행 업데이트 안 됨", warnStyle},
                {"grade", "불가", "주소 기반 자동 결정 — 엑셀의 grade 값은 무시됩니다.", lockStyle},
                {"terms_agreed / privacy_agreed", "가능", "true / false 값으로 동의 여부가 변경됩니다.", editStyle},
                {"현재대출수 / sns_provider", "불가", "시스템 자동 관리 — 업로드 시 무시됩니다.", lockStyle},
                {"삭제여부 / 가입일", "불가", "변경 불가 — 업로드 시 무시됩니다.", lockStyle},
        };

        for (Object[] rowData : rows) {
            Row row = sheet.createRow(r++);
            row.setHeightInPoints(getRowHeight((String) rowData[2]));
            createGuideCell(row, 0, (String) rowData[0], (CellStyle) rowData[3]);
            createGuideCell(row, 1, (String) rowData[1], (CellStyle) rowData[3]);
            Cell descCell = createGuideCell(row, 2, (String) rowData[2], (CellStyle) rowData[3]);
            descCell.getCellStyle().setWrapText(true);
        }

        r++; // 빈 줄
        Row note = sheet.createRow(r);
        note.setHeightInPoints(30);
        Cell nc = createGuideCell(note, 0,
                "※ 컬럼은 파일에 표시되지만 업로드 시 반영되지 않습니다.  |  업로드 기준: A열(user_id)",
                noteStyle);
        nc.getCellStyle().setWrapText(true);
    }

    // ── 도서 엑셀 안내 시트
    private void addBookGuideSheet(Workbook wb) {
        Sheet sheet = wb.createSheet("업로드 안내");

        sheet.setColumnWidth(0, 8000);
        sheet.setColumnWidth(1, 3500);
        sheet.setColumnWidth(2, 18000);

        CellStyle titleStyle  = guideTitle(wb);
        CellStyle headerStyle = guideHeader(wb);
        CellStyle lockStyle   = guideLock(wb);
        CellStyle editStyle   = guideEdit(wb);
        CellStyle warnStyle   = guideWarn(wb);
        CellStyle noteStyle   = guideNote(wb);

        int r = 0;

        Row title = sheet.createRow(r++);
        title.setHeightInPoints(22);
        Cell tc = title.createCell(0);
        tc.setCellValue("도서 엑셀 업로드 안내");
        tc.setCellStyle(titleStyle);

        r++;

        Row hRow = sheet.createRow(r++);
        hRow.setHeightInPoints(18);
        createGuideCell(hRow, 0, "컬럼", headerStyle);
        createGuideCell(hRow, 1, "수정 가능", headerStyle);
        createGuideCell(hRow, 2, "수정 시 발생하는 일", headerStyle);

        Object[][] rows = {
                {"book_id", "불가", "식별자 — 이 값으로 도서를 찾습니다. 수정해도 무시됩니다.", lockStyle},
                {"제목 / 저자 / 출판사", "가능", "도서 기본 정보가 즉시 반영됩니다.", editStyle},
                {"출판일 / ISBN", "불가", "업로드 시 무시됩니다.", lockStyle},
                {"카테고리", "가능",  "도서 분류가 변경됩니다.\n※ 목록 외 값도 허용되나 검색 필터에서 누락될 수 있습니다.", editStyle},
                {"청구기호 / 위치", "가능", "서가 위치 정보가 변경됩니다.", editStyle},
                {"image / link / 설명", "가능", "도서 상세 페이지에 즉시 반영됩니다.", editStyle},
                {"자료유형", "가능", "book / ebook / magazine / av / etc 중 하나만 허용됩니다.", editStyle},
                {"총권수", "가능", "⚠ 총 권수(total_copies)만 변경됩니다.\n대출 가능 권수(available_copies)는 자동으로 변경되지 않습니다.\n실물 입고 후 관리 화면에서 대출 가능 권수를 별도 조정하세요.", warnStyle},
                {"상태 (status)", "불가", "대출·예약 트랜잭션으로 자동 관리 — 업로드 시 무시됩니다.", lockStyle},
                {"대출가능권수 / 대출횟수", "불가", "시스템 자동 관리 — 업로드 시 무시됩니다.", lockStyle},
                {"삭제여부 / 등록일", "불가", "변경 불가 — 업로드 시 무시됩니다.", lockStyle},
        };

        for (Object[] rowData : rows) {
            Row row = sheet.createRow(r++);
            row.setHeightInPoints(getRowHeight((String) rowData[2]));
            createGuideCell(row, 0, (String) rowData[0], (CellStyle) rowData[3]);
            createGuideCell(row, 1, (String) rowData[1], (CellStyle) rowData[3]);
            Cell descCell = createGuideCell(row, 2, (String) rowData[2], (CellStyle) rowData[3]);
            descCell.getCellStyle().setWrapText(true);
        }

        r++;
        Row note = sheet.createRow(r);
        note.setHeightInPoints(30);
        Cell nc = createGuideCell(note, 0,
                "※ 컬럼은 파일에 표시되지만 업로드 시 반영되지 않습니다.  |  업로드 기준: A열(book_id)",
                noteStyle);
        nc.getCellStyle().setWrapText(true);
    }

    // ── 안내 시트 스타일 헬퍼
    private Cell createGuideCell(Row row, int col, String value, CellStyle style) {
        Cell cell = row.createCell(col);
        cell.setCellValue(value);
        cell.setCellStyle(style);
        return cell;
    }

    private float getRowHeight(String text) {
        long lines = text.chars().filter(c -> c == '\n').count() + 1;
        return Math.max(18f, lines * 16f);
    }

    private CellStyle guideTitle(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        Font f = wb.createFont();
        f.setBold(true);
        f.setFontHeightInPoints((short) 14);
        f.setColor(IndexedColors.DARK_BLUE.getIndex());
        s.setFont(f);
        return s;
    }

    private CellStyle guideHeader(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        Font f = wb.createFont();
        f.setBold(true);
        f.setColor(IndexedColors.WHITE.getIndex());
        s.setFont(f);
        s.setFillForegroundColor(IndexedColors.DARK_BLUE.getIndex());
        s.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        s.setAlignment(HorizontalAlignment.CENTER);
        setBorder(s);
        return s;
    }

    private CellStyle guideLock(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        Font f = wb.createFont();
        f.setColor(IndexedColors.GREY_50_PERCENT.getIndex());
        s.setFont(f);
        s.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
        s.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        s.setWrapText(true);
        s.setVerticalAlignment(VerticalAlignment.TOP);
        setBorder(s);
        return s;
    }

    private CellStyle guideEdit(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        s.setWrapText(true);
        s.setVerticalAlignment(VerticalAlignment.TOP);
        setBorder(s);
        return s;
    }

    private CellStyle guideWarn(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        Font f = wb.createFont();
        f.setColor(IndexedColors.DARK_RED.getIndex());
        s.setFont(f);
        s.setFillForegroundColor(IndexedColors.LIGHT_YELLOW.getIndex());
        s.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        s.setWrapText(true);
        s.setVerticalAlignment(VerticalAlignment.TOP);
        setBorder(s);
        return s;
    }

    private CellStyle guideNote(Workbook wb) {
        CellStyle s = wb.createCellStyle();
        Font f = wb.createFont();
        f.setItalic(true);
        f.setColor(IndexedColors.GREY_50_PERCENT.getIndex());
        s.setFont(f);
        s.setWrapText(true);
        s.setVerticalAlignment(VerticalAlignment.TOP);
        return s;
    }

    private void setBorder(CellStyle s) {
        s.setBorderTop(BorderStyle.THIN);
        s.setBorderBottom(BorderStyle.THIN);
        s.setBorderLeft(BorderStyle.THIN);
        s.setBorderRight(BorderStyle.THIN);
        s.setTopBorderColor(IndexedColors.GREY_25_PERCENT.getIndex());
        s.setBottomBorderColor(IndexedColors.GREY_25_PERCENT.getIndex());
        s.setLeftBorderColor(IndexedColors.GREY_25_PERCENT.getIndex());
        s.setRightBorderColor(IndexedColors.GREY_25_PERCENT.getIndex());
    }
}