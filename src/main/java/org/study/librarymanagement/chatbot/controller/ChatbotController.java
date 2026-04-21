package org.study.librarymanagement.chatbot.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.chatbot.service.ChatbotService;
import org.study.librarymanagement.chatbot.vo.ChatMessageVO;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;
import org.study.librarymanagement.chatbot.vo.ChatbotQuickMenuVO;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/chatbot")
public class ChatbotController {
    @Autowired
    private ChatbotService chatbotService;

    private static final String CONV_ID = "latest";

    // 사용자 ID 추출
    private String getUserId(HttpSession session) {
        Object uvo = session.getAttribute("uvo");
        if (uvo != null) {
            try {
                // users.user_id (Long)를 String으로
                return uvo.getClass().getMethod("getUserId")
                        .invoke(uvo).toString();
            } catch (Exception ignored) {}
        }
        // 비로그인: 세션ID 앞 12자리 사용
        return "guest_" + session.getId().substring(0, 12);
    }

    // 대화 이력 조회
    @GetMapping("/history")
    public ResponseEntity<List<ChatMessageVO>> getHistory(HttpSession session) {
        return ResponseEntity.ok(chatbotService.getChatList(getUserId(session), CONV_ID));
    }

    // 메시지 전송
    @PostMapping("/send")
    public ResponseEntity<Map<String, String>> sendMessage(
            @RequestBody Map<String, String> body,
            HttpSession session) {

        String message = body.getOrDefault("message", "").trim();
        if (message.isEmpty()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", "메시지를 입력해 주세요."));
        }

        String userId = getUserId(session);
        String answer = chatbotService.sendMessage(userId, CONV_ID, message);

        return ResponseEntity.ok(Map.of("answer", answer));
    }

    // 대화 초기화
    @PostMapping("/clear")
    public ResponseEntity<Map<String, String>> clearChat(HttpSession session) {
        String userId = getUserId(session);
        chatbotService.clearChat(userId, CONV_ID);
        return ResponseEntity.ok(Map.of("message", "대화가 초기화되었습니다."));
    }

    // FAQ 퀵버튼 목록
    @GetMapping("/faq")
    public ResponseEntity<?> getFaqList(
            @RequestParam(required = false) String category) {
        if (category != null && !category.isEmpty()) {
            // category 있으면 해당 FAQ 단건 answer 즉시 반환
            List<ChatbotFaqVO> list = chatbotService.getFaqListByCategory(category);
            if (!list.isEmpty()) {
                return ResponseEntity.ok(Map.of("answer", list.get(0).getAnswer()));
            }
            return ResponseEntity.ok(Map.of("answer", "해당 항목에 대한 FAQ가 없습니다."));
        }
        // category 없으면 전체 목록 (퀵버튼 4개용)
        return ResponseEntity.ok(chatbotService.getFaqList());
    }

    // 도서 추천
    @GetMapping("/recommend")
    public ResponseEntity<List<Map<String, Object>>> getRecommendBooks() {
        return ResponseEntity.ok(chatbotService.getRecommendBooks());
    }

    // /message(자연어 질의) 추가
    @PostMapping("/message")
    public ResponseEntity<Map<String, String>> sendMessageV2(
            @RequestBody Map<String, String> body, HttpSession session) {
        String message = body.getOrDefault("message", "").trim();
        if (message.isEmpty())
            return ResponseEntity.badRequest()
                    .body(Map.of("error", "메시지를 입력해 주세요."));
        String answer = chatbotService.sendMessage(getUserId(session), CONV_ID, message);
        return ResponseEntity.ok(Map.of("answer", answer));
    }

    // 퀵메뉴 목록
    @GetMapping("/quickmenu")
    public ResponseEntity<List<ChatbotQuickMenuVO>> getQuickMenuList() {
        return ResponseEntity.ok(chatbotService.getQuickMenuList());
    }

    @PostMapping("/feedback")
    public ResponseEntity<Map<String, String>> feedback(
            @RequestBody Map<String, String> body, HttpSession session) {
        String question = body.getOrDefault("question", "").trim();
        String answer   = body.getOrDefault("answer",   "").trim();
        if (question.isEmpty())
            return ResponseEntity.badRequest().body(Map.of("error", "질문이 비어있습니다."));
        chatbotService.saveFeedback(getUserId(session), question, answer);
        return ResponseEntity.ok(Map.of("message", "피드백이 저장되었습니다."));
    }
}
