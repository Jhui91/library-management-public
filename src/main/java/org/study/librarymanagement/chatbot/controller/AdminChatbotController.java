package org.study.librarymanagement.chatbot.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.chatbot.mapper.ChatbotMapper;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Controller
@RequestMapping("/admin/chatbot")
public class AdminChatbotController {
    @Autowired
    private ChatbotMapper chatbotMapper;

    // FAQ 목록 화면
    @GetMapping("/faq")
    public String faqList(@RequestParam(required = false) String q,
                          @RequestParam(required = false) String category,
                          @RequestParam(required = false) String is_active,
                          Model model) {
        Map<String, Object> params = new HashMap<>();
        params.put("q", q);
        params.put("category", category);
        params.put("is_active", is_active);

        List<ChatbotFaqVO> faqList = chatbotMapper.getAdminFaqList(params);
        model.addAttribute("faqList", faqList);
        return "admin/chatbot/faq";
    }

    // FAQ 단건 조회 (수정 모달 Ajax용)
    @GetMapping("/faq/{id}")
    @ResponseBody
    public ResponseEntity<ChatbotFaqVO> getFaq(@PathVariable("id") Long id) {
        ChatbotFaqVO faq = chatbotMapper.getFaqById(id);
        if (faq == null) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(faq);
    }

    // FAQ 등록
    @PostMapping("/faq")
    public String insertFaq(ChatbotFaqVO faqVO) {
        faqVO.setIs_active(1);
        chatbotMapper.insertFaq(faqVO);
        return "redirect:/admin/chatbot/faq";
    }

    // FAQ 수정
    @PostMapping("/faq/{id}")
    public String updateFaq(@PathVariable("id") Long id,
                            ChatbotFaqVO faqVO,
                            @RequestParam(required = false) String _method) {
        faqVO.setFaq_id(id);
        chatbotMapper.updateFaq(faqVO);
        return "redirect:/admin/chatbot/faq";
    }

    // FAQ 활성/비활성 토글
    @PostMapping("/faq/{id}/status")
    @ResponseBody
    public ResponseEntity<Map<String, String>> toggleFaqActive(
            @PathVariable("id") Long id,
            @RequestParam("is_active") int isActive) {
        chatbotMapper.updateFaqActive(id, isActive);
        return ResponseEntity.ok(Map.of("message", "처리되었습니다."));
    }

    // 미응답 목록 화면
    @GetMapping("/unanswered")
    public String unansweredList(@RequestParam(required = false) String q,
                                 @RequestParam(required = false) String is_resolved,
                                 Model model) {
        Map<String, Object> params = new HashMap<>();
        params.put("q", q);
        params.put("is_resolved", is_resolved);

        List<Map<String, Object>> logList = chatbotMapper.getAdminUnansweredList(params);
        Map<String, Object> stats = chatbotMapper.getUnansweredStats();

        model.addAttribute("logList", logList);
        model.addAttribute("totalCount", stats.get("totalCount"));
        model.addAttribute("unresolvedCount", stats.get("unresolvedCount"));
        model.addAttribute("resolvedCount", stats.get("resolvedCount"));
        model.addAttribute("todayCount", stats.get("todayCount"));
        return "admin/chatbot/unanswered";
    }

    // 미응답 → 무시(처리 완료)
    @PostMapping("/unanswered/{id}/resolve")
    @ResponseBody
    public ResponseEntity<Map<String, String>> resolve(@PathVariable("id") Long id) {
        chatbotMapper.resolveUnanswered(id);
        return ResponseEntity.ok(Map.of("message", "처리되었습니다."));
    }

    // 미응답 → FAQ 등록 + 매핑
    @PostMapping("/unanswered/map")
    public String mapToFaq(@RequestParam Long log_id,
                           ChatbotFaqVO faqVO) {
        // 1. FAQ 등록
        faqVO.setIs_active(1);
        chatbotMapper.insertFaq(faqVO);
        Long newFaqId = faqVO.getFaq_id();

        // 2. 미응답 로그에 FAQ 연결 + 처리 완료
        chatbotMapper.mapUnansweredToFaq(log_id, newFaqId);

        return "redirect:/admin/chatbot/unanswered";
    }
}
