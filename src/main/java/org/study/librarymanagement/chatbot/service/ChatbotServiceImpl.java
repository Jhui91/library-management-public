package org.study.librarymanagement.chatbot.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.chatbot.mapper.ChatbotMapper;
import org.study.librarymanagement.chatbot.vo.ChatMessageVO;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;
import org.study.librarymanagement.chatbot.vo.ChatbotQuickMenuVO;

import java.time.DayOfWeek;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.*;

@Slf4j
@Service
public class ChatbotServiceImpl implements ChatbotService {
    @Autowired
    private ChatbotMapper chatbotMapper;

    @Autowired
    private ChatGPTService chatGPTService;

    private static final String LOAN_LIST_URL = "/mypage/loans";
    private static final String RESERVATION_LIST_URL = "/mypage/reservations";

    // 도서관 시스템 프롬프트 ---------------------------------------------
    private static final String BASE_SYSTEM_PROMPT =
            "당신은 서울작은도서관의 AI 사서 '나비'입니다.\n"
            + "아래 역할을 수행합니다:\n"
            + "  1. 도서관 이용 안내 (이용시간, 출입, 대출·반납·예약 절차)\n"
            + "  2. 소장 도서 검색 및 대출 가능 여부 안내\n"
            + "  3. 사서 추천 도서 및 신작 도서 안내\n"
            + "  4. 기분·상황·키워드 기반 도서 추천\n"
            + "  5. 줄거리·내용으로 책 제목 찾기\n\n"
            + "답변 규칙:\n"
            + "  - 반드시 한국어로 답변\n"
            + "  - 도서 정보는 아래 [도서관 데이터]를 최우선으로 사용\n"
            + "  - 소장 도서 언급 시 대출 가능 여부(status)를 반드시 표시\n"
            + "  - [도서관 데이터]에 해당 도서가 없으면 반드시 '소장하고 있지 않습니다'라고 안내\n"
            + "  - [도서관 데이터] 없이 도서 소장·대출 여부를 절대 추측하지 말 것\n"
            + "  - 도서관 외 질문에는 '도서관 관련 질문을 해주세요' 로 안내\n"
            + "  - 개인정보·기업기밀 입력은 정중히 거절\n"
            + "  - 답변은 친절하고 간결하게, 이모지 사용하지 않음\n";

    // -----------------------------------------------------------------

    // 도서관 운영 시간 (시작시간, 종료시간)
    private static final Map<DayOfWeek, int[]> LIBRARY_HOURS = new EnumMap<>(DayOfWeek.class);
    private static final String[] DAY_NAMES = {"월요일","화요일","수요일","목요일","금요일","토요일","일요일"};
    static {
        LIBRARY_HOURS.put(DayOfWeek.MONDAY,    new int[]{9, 18});
        LIBRARY_HOURS.put(DayOfWeek.TUESDAY,   new int[]{9, 18});
        LIBRARY_HOURS.put(DayOfWeek.WEDNESDAY, new int[]{9, 18});
        LIBRARY_HOURS.put(DayOfWeek.THURSDAY,  new int[]{9, 18});
        LIBRARY_HOURS.put(DayOfWeek.FRIDAY,    new int[]{9, 18});
        LIBRARY_HOURS.put(DayOfWeek.SATURDAY,  new int[]{9, 17});
        // 일요일: 없음 = 휴관
    }

    // 의도 분류 키워드 맵
    private static final Map<String, String[]> INTENT_KEYWORDS = new LinkedHashMap<>();
    static {
        INTENT_KEYWORDS.put("MY_LOANS", new String[]{
                "내 대출", "내대출", "빌린 책", "대출 현황", "대출현황",
                "빌린책", "반납해야", "반납 예정", "연체"});
        INTENT_KEYWORDS.put("MY_RESERVATIONS", new String[]{
                "내 예약", "내예약", "예약 현황", "예약현황",
                "예약한 책", "예약한책", "예약 상태"});
        INTENT_KEYWORDS.put("OPERATING_HOURS", new String[]{
                "운영시간", "영업시간", "몇 시까지", "몇시까지", "지금 열어", "지금 운영",
                "지금 하나요", "지금 해요", "문 열", "문 닫", "오늘 열", "휴관",
                "이용시간", "몇 시에 열", "몇시에 열", "언제 열", "언제 닫", "지금 이용",
                "오픈", "열려있", "닫혀있", "운영 중", "영업 중"});
        INTENT_KEYWORDS.put("BOOK_AVAILABLE", new String[]{
                "대출 가능", "빌릴 수", "있나요", "있어요", "있는지", "대출되나", "빌릴 수 있"});
        INTENT_KEYWORDS.put("BOOK_SEARCH", new String[]{
                "찾아줘", "검색", "어떤 책", "무슨 책", "책 있어", "책 있나", "저자", "작가"});
        INTENT_KEYWORDS.put("NEW_BOOKS", new String[]{
                "신작", "새로 나온", "최신", "신간", "새책", "새 책"});
        INTENT_KEYWORDS.put("RECOMMENDED", new String[]{
                "사서 추천", "추천도서", "추천 도서", "사서가 추천", "이달의 책"});
        INTENT_KEYWORDS.put("POPULAR", new String[]{
                "인기", "많이 빌리", "베스트", "많이 읽는", "인기 도서", "인기 책"});
        INTENT_KEYWORDS.put("RECOMMEND_MOOD", new String[]{
                "우울", "슬프", "힘들", "지쳐", "위로", "행복", "설레", "무섭", "외로",
                "기분", "기운", "힐링", "위안", "공감", "감동", "재미", "웃기"});
        INTENT_KEYWORDS.put("RECOMMEND_GENRE", new String[]{
                "소설", "에세이", "자기계발", "경제", "역사", "철학", "과학", "시집",
                "추천", "재밌는 책", "좋은 책", "읽을 만한"});
        INTENT_KEYWORDS.put("PLOT_SEARCH", new String[]{
                "줄거리", "내용이", "스토리", "이런 내용", "이런 이야기", "이런 줄거리", "내용은"});
    }

    @Override
    public List<ChatMessageVO> getChatList(String userId, String conversationId) {
        ChatMessageVO param = new ChatMessageVO();
        param.setUserId(userId);
        param.setConversationId(conversationId);
        return chatbotMapper.getChatList(param);
    }

    @Override
    public Map<String, Object> sendMessage(String userId, String conversationId, String userMessage) {

        // 1. 사용자 메시지 DB 저장
        ChatMessageVO userVO = new ChatMessageVO();
        userVO.setUserId(userId);
        userVO.setConversationId(conversationId);
        userVO.setRole("user");
        userVO.setContent(userMessage);
        chatbotMapper.insertChat(userVO);

        String intent = detectIntent(userMessage.toLowerCase());

        if ("MY_LOANS".equals(intent)) {
            return handleMyLoans(userId, conversationId);
        }

        if ("MY_RESERVATIONS".equals(intent)) {
            return handleMyReservations(userId, conversationId);
        }

        // 2. FAQ 키워드 매칭 먼저 (빠른 응답)
        ChatbotFaqVO faq = chatbotMapper.findFaqByKeyword(userMessage);
        if (faq != null) {
            String faqAnswer = faq.getAnswer();
            saveAssistantAnswer(userId, conversationId, faqAnswer);
            return resultText(faqAnswer);
        }

        // 3. 의도 분류 → 도서 DB에서 관련 정보 조회
        List<Map<String, Object>> cardBooks = new ArrayList<>();
        String dbContext = buildDbContext(userMessage, cardBooks);

        // 4. 대화 이력 조회
        ChatMessageVO param = new ChatMessageVO();
        param.setUserId(userId);
        param.setConversationId(conversationId);
        List<ChatMessageVO> history = chatbotMapper.getChatList(param);

        // 5. GPT messages 구성
        List<Map<String, String>> messages = new ArrayList<>();

        // 시스템 프롬프트 = 기본 역할 + 현재 시간 + 도서 DB 데이터 주입
        String systemContent = BASE_SYSTEM_PROMPT + buildCurrentTimeContext();
        if (!dbContext.isEmpty()) {
            systemContent += "\n\n[도서관 데이터 — 반드시 이 정보를 답변에 활용하세요]\n" + dbContext;
        }
        Map<String, String> systemMsg = new HashMap<>();
        systemMsg.put("role", "system");
        systemMsg.put("content", systemContent);
        messages.add(systemMsg);

        // 이전 대화 이력 (문맥 유지)
        for (ChatMessageVO vo : history) {
            if ("system".equals(vo.getRole())) continue;
            Map<String, String> msg = new HashMap<>();
            msg.put("role",    vo.getRole());
            msg.put("content", vo.getContent());
            messages.add(msg);
        }

        // 6. GPT 호출
        String answer;
        try {
            answer = chatGPTService.chat(messages);
        } catch (Exception e) {
            log.error("ChatGPT API 오류: {}", e.getMessage());
            // GPT 실패 시에만 미응답 로그 저장
            answer = "죄송해요, 잠시 오류가 발생했어요. 잠시 후 다시 시도해 주세요.";
            chatbotMapper.insertUnansweredLog(userMessage, answer, userId);
            saveAssistantAnswer(userId, conversationId, answer);
            return resultText(answer);
        }

        // 7. 범위 이탈 자동 감지 → 미응답 로그
        if (isOutOfScope(answer)) {
            chatbotMapper.insertUnansweredLog(userMessage, answer, userId);
            log.info("[미응답 자동감지] question={}", userMessage);
        }

        // 8. 답변 DB 저장
        if (!cardBooks.isEmpty()) {
            // GPT 답변에 실제로 언급된 도서만 필터링
            List<Map<String, Object>> mentionedBooks = filterMentionedBooks(answer, cardBooks);

            if (!mentionedBooks.isEmpty()) {
                String cardJson = buildCardJson("book", mentionedBooks, "/search-results");
                saveAssistantAnswer(userId, conversationId, answer, cardJson);

                Map<String, Object> result = new HashMap<>();
                result.put("answer",   answer);
                result.put("cardType", "book");
                result.put("cards",    mentionedBooks);
                result.put("moreLink", "/search-results");
                return result;
            }
        }

        saveAssistantAnswer(userId, conversationId, answer, null);

        // 9. 도서 카드가 있으면 함께 반환
        if (!cardBooks.isEmpty()) {
            String cardJson = buildCardJson("book", cardBooks, "/search-results");
            saveAssistantAnswer(userId, conversationId, answer, cardJson);

            Map<String, Object> result = new HashMap<>();
            result.put("answer",   answer);
            result.put("cardType", "book");
            result.put("cards",    cardBooks);
            result.put("moreLink", "/search-results");
            return result;
        }
        saveAssistantAnswer(userId, conversationId, answer, null);
        return resultText(answer);
    }

    private List<Map<String, Object>> filterMentionedBooks(String answer, List<Map<String, Object>> books) {
        if (answer == null || answer.isBlank()) return books;
        List<Map<String, Object>> filtered = new ArrayList<>();
        for (Map<String, Object> book : books) {
            String title = str(book.get("title"));
            if (!title.isEmpty() && answer.contains(title)) {
                filtered.add(book);
            }
        }
        return filtered.isEmpty() ? books : filtered;
    }

    private String buildCardJson(String cardType, List<Map<String, Object>> books, String moreLink) {
        try {
            com.google.gson.JsonObject obj = new com.google.gson.JsonObject();
            obj.addProperty("cardType", cardType);
            obj.addProperty("moreLink", moreLink);
            obj.add("cards", new com.google.gson.Gson().toJsonTree(books));
            return obj.toString();
        } catch (Exception e) {
            return null;
        }
    }

    // ── 내 대출 현황 처리 ────────────────────────────────────────
    private Map<String, Object> handleMyLoans(String userId, String conversationId) {
        if (userId.startsWith("guest_")) {
            String msg = "대출 현황을 확인하려면 로그인이 필요합니다.";
            saveAssistantAnswer(userId, conversationId, msg, null);
            return resultText(msg);
        }
        List<Map<String, Object>> loans = chatbotMapper.getUserLoansForChat(userId);
        if (loans.isEmpty()) {
            String msg = "현재 대출 중인 도서가 없습니다.";
            saveAssistantAnswer(userId, conversationId, msg, null);
            return resultText(msg);
        }
        String answer = "현재 대출 중인 도서 " + loans.size() + "권입니다."
                + (loans.size() > 4 ? " (최근 4권만 표시합니다)" : "");

        String cardJson = buildCardJson("loan", loans, LOAN_LIST_URL);
        saveAssistantAnswer(userId, conversationId, answer, cardJson);

        Map<String, Object> result = new HashMap<>();
        result.put("answer",   answer);
        result.put("cardType", "loan");
        result.put("cards",    loans);
        result.put("moreLink", LOAN_LIST_URL);
        return result;
    }

    // ── 내 예약 현황 처리 ────────────────────────────────────────
    private Map<String, Object> handleMyReservations(String userId, String conversationId) {
        if (userId.startsWith("guest_")) {
            String msg = "예약 현황을 확인하려면 로그인이 필요합니다.";
            saveAssistantAnswer(userId, conversationId, msg, null);
            return resultText(msg);
        }
        List<Map<String, Object>> reservations = chatbotMapper.getUserReservationsForChat(userId);
        if (reservations.isEmpty()) {
            String msg = "현재 예약 중인 도서가 없습니다.";
            saveAssistantAnswer(userId, conversationId, msg, null);
            return resultText(msg);
        }
        String answer = "현재 예약 중인 도서 " + reservations.size() + "권입니다."
                + (reservations.size() > 4 ? " (최근 4권만 표시합니다)" : "");

        String cardJson = buildCardJson("reservation", reservations, RESERVATION_LIST_URL);
        saveAssistantAnswer(userId, conversationId, answer, cardJson);

        Map<String, Object> result = new HashMap<>();
        result.put("answer",   answer);
        result.put("cardType", "reservation");
        result.put("cards",    reservations);
        result.put("moreLink", RESERVATION_LIST_URL);
        return result;
    }

    @Override
    public void saveFeedback(String userId, String question, String gptAnswer) {
        chatbotMapper.insertFeedbackLog(question, gptAnswer, userId);
        log.info("[사용자 피드백👎] userId={}, question={}", userId, question);
    }

    @Override
    public void clearChat(String userId, String conversationId) {
        chatbotMapper.clearChat(userId, conversationId);
    }

    @Override
    public List<ChatbotFaqVO> getFaqList() {
        return chatbotMapper.getFaqList();
    }

    @Override
    public List<ChatbotQuickMenuVO> getQuickMenuList() {
        return chatbotMapper.getQuickMenuList();
    }

    @Override
    public List<ChatbotFaqVO> getFaqListByCategory(String category) {
        return chatbotMapper.getFaqListByCategory(category);
    }

    @Override
    public List<Map<String, Object>> getRecommendBooks() {
        return chatbotMapper.getRecommendBooksForUser();
    }

    private boolean isOutOfScope(String answer) {
        if (answer == null || answer.isBlank()) return true;
        return answer.contains("도서관 관련 질문을 해주세요");
    }

    // 의도 분류 후 도서 DB 컨텍스트 생성
    private String buildDbContext(String message, List<Map<String, Object>> outBooks) {
        String msg = message.toLowerCase();
        StringBuilder ctx = new StringBuilder();
        List<Map<String, Object>> books = null;

        // 의도별 처리
        String intent = detectIntent(msg);

        switch (intent) {
            case "OPERATING_HOURS":
                ctx.append(buildOperatingHoursContext());
                break;

            case "NEW_BOOKS":
                books = chatbotMapper.getNewBooksForChat();
                ctx.append(formatBooks("신작 도서 목록", books));
                break;

            case "RECOMMENDED":
                books = chatbotMapper.getRecommendedBooksForChat();
                ctx.append(formatBooks("사서 추천 도서 목록", books));
                break;

            case "POPULAR":
                books = chatbotMapper.getPopularBooksForChat();
                ctx.append(formatBooks("인기 대출 도서 TOP 5", books));
                break;

            case "BOOK_AVAILABLE":
            case "BOOK_SEARCH":
                // 메시지에서 키워드 추출해서 검색
                String keyword = extractBookKeyword(msg);
                if (!keyword.isEmpty()) {
                    List<Map<String, Object>> results = chatbotMapper.searchBooksForChat(keyword);
                    if (!results.isEmpty()) {
                        ctx.append(formatBooks("'" + keyword + "' 검색 결과", results));
                        books = results;
                    } else {
                        // 검색 결과 없을 때 GPT에게 명시적으로 알림
                        ctx.append("※ '" + keyword + "' 도서는 현재 소장 목록에 없습니다.\n")
                            .append("반드시 '해당 도서는 소장하고 있지 않습니다'라고 안내하세요.\n");
                    }
                }
                break;

            case "PLOT_SEARCH":
                // 줄거리 기반 → 소설 카테고리에서 검색 + GPT가 추론
                books = chatbotMapper.getBooksByCategoryForChat("소설");
                ctx.append(formatBooks("소설 목록 (줄거리 매칭 참고용)", books));
                ctx.append("\n※ 위 목록을 참고하되, 줄거리로 추론해 답변하세요.\n");
                break;

            case "RECOMMEND_MOOD":
                // 기분/상황 기반 → 소설·에세이 추천
                List<Map<String, Object>> novels = chatbotMapper.getBooksByCategoryForChat("소설");
                List<Map<String, Object>> essays = chatbotMapper.getBooksByCategoryForChat("에세이");
                ctx.append(formatBooks("추천 소설·에세이", novels));
                ctx.append(formatBooks("추천 에세이", essays));
                ctx.append("\n※ 사용자의 감정 상태에 맞는 도서를 위 목록에서 추천하고,"
                        + " 목록에 없으면 일반적인 추천도 가능합니다.\n");
                books = new ArrayList<>(novels);
                books.addAll(essays);
                break;

            case "RECOMMEND_GENRE":
                // 장르 기반 검색
                String genre = extractGenreKeyword(msg);
                if (!genre.isEmpty()) {
                    String titleKw = extractBookKeyword(msg);
                    if (!titleKw.isEmpty() && !titleKw.equals(genre)) {
                        books = chatbotMapper.searchBooksForChat(titleKw);
                        ctx.append(formatBooks("'" + titleKw + "' 검색 결과", books));
                    } else {
                        books = chatbotMapper.getBooksByCategoryForChat(genre);
                        ctx.append(formatBooks("'" + genre + "' 카테고리 도서", books));
                    }
                } else {
                    // 장르 키워드 없으면 제목 키워드로 검색 시도
                    String titleKw = extractBookKeyword(msg);
                    if (!titleKw.isEmpty()) {
                        books = chatbotMapper.searchBooksForChat(titleKw);
                        ctx.append(formatBooks("'" + titleKw + "' 검색 결과", books));
                    }
                }
                // 추천 도서도 함께
                List<Map<String, Object>> recBooks = chatbotMapper.getRecommendedBooksForChat();
                ctx.append(formatBooks("사서 추천 도서", recBooks));
                if (books == null) books = recBooks;
                break;

            default:
                // 의도 불명확 → 메시지에서 키워드 추출 시도
                String kw = extractBookKeyword(msg);
                if (!kw.isEmpty()) {
                    List<Map<String, Object>> results = chatbotMapper.searchBooksForChat(kw);
                    if (!results.isEmpty()) {
                        ctx.append(formatBooks("'" + kw + "' 관련 도서", results));
                        books = results;
                    }
                }
                break;
        }

        if (books != null) outBooks.addAll(books);
        return ctx.toString();
    }

    // 현재 시간을 시스템 프롬프트에 항상 주입
    private String buildCurrentTimeContext() {
        LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Seoul"));
        String dayName = DAY_NAMES[now.getDayOfWeek().getValue() - 1];
        return String.format(
                "\n\n[현재 일시] %d년 %d월 %d일 (%s) %02d:%02d",
                now.getYear(), now.getMonthValue(), now.getDayOfMonth(),
                dayName, now.getHour(), now.getMinute());
    }

    // 운영 시간 문의 시 상세 컨텍스트 생성
    private String buildOperatingHoursContext() {
        LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Seoul"));
        DayOfWeek dow = now.getDayOfWeek();
        int hour = now.getHour();
        int minute = now.getMinute();
        String dayName = DAY_NAMES[dow.getValue() - 1];

        StringBuilder ctx = new StringBuilder();
        ctx.append("▶ 현재 일시\n");
        ctx.append(String.format(" - %d년 %d월 %d일 (%s) %02d:%02d\n",
                now.getYear(), now.getMonthValue(), now.getDayOfMonth(), dayName, hour, minute));

        ctx.append("\n▶ 도서관 운영 시간\n");
        ctx.append(" - 월~금: 09:00 ~ 18:00\n");
        ctx.append(" - 토요일: 09:00 ~ 17:00\n");
        ctx.append(" - 일요일·공휴일: 휴관\n");

        int[] todayHours = LIBRARY_HOURS.get(dow);
        boolean isOpen = todayHours != null && hour >= todayHours[0] && hour < todayHours[1];

        ctx.append("\n▶ 현재 운영 상태: ").append(isOpen ? "운영 중" : "운영 종료 / 휴관").append("\n");
        if (todayHours != null && !isOpen) {
            if (hour < todayHours[0]) {
                ctx.append(String.format(" - 오늘 개관 시간: %02d:00\n", todayHours[0]));
            } else {
                ctx.append(" - 오늘 운영이 종료되었습니다 (폐관 시간: ")
                        .append(todayHours[1]).append(":00)\n");
            }
        } else if (todayHours == null) {
            ctx.append(" - 오늘은 휴관일입니다.\n");
        }

        ctx.append("\n※ 위 정보를 바탕으로 현재 운영 여부를 정확하게 안내하세요.\n");
        return ctx.toString();
    }

    // 의도 분류
    private String detectIntent(String msg) {
        for (Map.Entry<String, String[]> entry : INTENT_KEYWORDS.entrySet()) {
            for (String kw : entry.getValue()) {
                if (msg.contains(kw)) {
                    return entry.getKey();
                }
            }
        }
        return "UNKNOWN";
    }

    // 메시지에서 도서 검색 키워드 추출
    private String extractBookKeyword(String msg) {
        // 불필요한 조사·서술어 제거 후 핵심 명사 추출
        String cleaned = msg
                .replaceAll("(있나요|있어요|있는지|대출|빌릴|수|찾아줘|검색|알려줘|알려주세요|"
                        + "어디|있어|인가요|입니까|이에요|이야|이란|이라는|관련|책|도서"
                        + "|추천|해줘|주세요|작품|나오는|소설|에세이|장르|카테고리"
                        + "|작가|저자)", "")
                .replaceAll("[가-힣]{1}[은는이가을를의로에서도만]\\b", "")
                .trim();
        // 2글자 이상인 토큰 추출
        for (String token : cleaned.split("\\s+")) {
            token = token.trim();
            if (token.length() >= 2) return token;
        }
        return "";
    }

    // 장르 키워드 추출
    private String extractGenreKeyword(String msg) {
        String[] genres = {"소설", "에세이", "자기계발", "경제", "역사", "철학",
                "과학", "시", "컴퓨터", "예술", "건강", "아동", "청소년"};
        for (String g : genres) {
            if (msg.contains(g)) return g;
        }
        return "";
    }

    // 도서 목록 → GPT에 넘길 텍스트로 포맷
    private String formatBooks(String label, List<Map<String, Object>> books) {
        if (books == null || books.isEmpty()) return "";
        StringBuilder sb = new StringBuilder();
        sb.append("▶ ").append(label).append("\n");
        for (Map<String, Object> b : books) {
            String status = str(b.get("status"));
            // 대출 상태 한국어 변환
            String statusKo;
            switch (status) {
                case "available": statusKo = "대출 가능(" + str(b.get("available_copies")) + "/" + str(b.get("total_copies")) + "권)"; break;
                case "borrowed":  statusKo = "대출 중"; break;
                case "reserved":  statusKo = "예약 중"; break;
                case "lost":      statusKo = "분실"; break;
                case "damaged":   statusKo = "파손"; break;
                default:          statusKo = status;
            }
            String desc = str(b.get("description"));
            sb.append(" - 제목: ").append(str(b.get("title")))
                    .append(" | 저자: ").append(str(b.get("author")))
                    .append(" | 분류: ").append(str(b.get("category")))
                    .append(" | 상태: ").append(statusKo);
            if (!str(b.get("location")).isEmpty()) sb.append(" | 위치: ").append(str(b.get("location")));
            if (!desc.isEmpty()) sb.append("\n   설명: ").append(desc.length() > 100 ? desc.substring(0, 100) + "..." : desc);
            sb.append("\n");
        }
        return sb.toString();
    }

    private String str(Object obj) {
        return obj != null ? obj.toString() : "";
    }

    // private
    private void saveAssistantAnswer(String userId, String conversationId, String content, String cardDataJson) {
        ChatMessageVO answerVO = new ChatMessageVO();
        answerVO.setUserId(userId);
        answerVO.setConversationId(conversationId);
        answerVO.setRole("assistant");
        answerVO.setContent(content);
        answerVO.setCardData(cardDataJson);
        chatbotMapper.insertChat(answerVO);
    }

    private void saveAssistantAnswer(String userId, String conversationId, String content) {
        saveAssistantAnswer(userId, conversationId, content, null);
    }

    private Map<String, Object> resultText(String answer) {
        Map<String, Object> r = new HashMap<>();
        r.put("answer", answer);
        return r;
    }
}
