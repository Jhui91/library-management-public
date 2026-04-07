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
        Object loginUser = session.getAttribute("loginUser");
        if (loginUser != null) {
            try {
                // users.user_id (Long)를 String으로
                return loginUser.getClass().getMethod("getUserId")
                        .invoke(loginUser).toString();
            } catch (Exception ignored) {}
        }
        // 비로그인: 세션ID 앞 12자리 사용
        return "guest_" + session.getId().substring(0, 12);
    }

    // 대화 이력 조회
    @GetMapping("/history")
    public ResponseEntity<List<ChatMessageVO>> getHistory(HttpSession session) {
        String userId = getUserId(session);
        List<ChatMessageVO> list = chatbotService.getChatList(userId, CONV_ID);
        return ResponseEntity.ok(list);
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

        Map<String, String> result = new HashMap<>();
        result.put("answer", answer);
        return ResponseEntity.ok(result);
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
    public ResponseEntity<List<ChatbotFaqVO>> getFaqList() {
        return ResponseEntity.ok(chatbotService.getFaqList());
    }

    // 퀵메뉴 목록
    @GetMapping("/quickmenu")
    public ResponseEntity<List<ChatbotQuickMenuVO>> getQuickMenuList() {
        return ResponseEntity.ok(chatbotService.getQuickMenuList());
    }
}
