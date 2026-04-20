package org.study.librarymanagement.chatbot.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.chatbot.mapper.ChatbotMapper;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;
import org.study.librarymanagement.chatbot.vo.ChatbotQuickMenuVO;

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
                          @RequestParam(required = false) String isActive,
                          Model model) {
        Map<String, Object> params = new HashMap<>();
        params.put("q", q);
        params.put("category", category);
        params.put("isActive", isActive);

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
        faqVO.setIsActive(1);
        chatbotMapper.insertFaq(faqVO);
        return "redirect:/admin/chatbot/faq";
    }

    // FAQ 수정
    @PostMapping("/faq/{id}")
    public String updateFaq(@PathVariable("id") Long id,
                            ChatbotFaqVO faqVO,
                            @RequestParam(required = false) String _method) {
        faqVO.setFaqId(id);
        chatbotMapper.updateFaq(faqVO);
        return "redirect:/admin/chatbot/faq";
    }

    // 퀵메뉴 삭제
    @PostMapping("/faq/{id}/delete")
    @ResponseBody
    public ResponseEntity<Map<String, String>> deleteFaq(
            @PathVariable("id") Long id) {
        chatbotMapper.deleteFaq(id);
        return ResponseEntity.ok(Map.of("message", "삭제되었습니다."));
    }

    // 미응답 목록 화면
    @GetMapping("/unanswered")
    public String unansweredList(@RequestParam(required = false) String q,
                                 @RequestParam(required = false) String isResolved,
                                 Model model) {
        Map<String, Object> params = new HashMap<>();
        params.put("q", q);
        params.put("isResolved", isResolved);

        List<Map<String, Object>> logList = chatbotMapper.getAdminUnansweredList(params);
        Map<String, Object> stats = chatbotMapper.getUnansweredStats();

        model.addAttribute("logList", logList);
        model.addAttribute("totalCount", stats.get("totalCount"));
        model.addAttribute("unresolvedCount", stats.get("unresolvedCount"));
        model.addAttribute("resolvedCount", stats.get("resolvedCount"));
        model.addAttribute("todayCount", stats.get("todayCount"));
        return "admin/chatbot/unanswered";
    }

    @PostMapping("/unanswered/{id}/approve")
    @ResponseBody
    public ResponseEntity<Map<String, String>> approve(@PathVariable("id") Long id) {
        chatbotMapper.updateUnansweredStatus(id, "approved");
        return ResponseEntity.ok(Map.of("message", "승인 처리되었습니다."));
    }

    @PostMapping("/unanswered/{id}/reject")
    @ResponseBody
    public ResponseEntity<Map<String, String>> reject(@PathVariable("id") Long id) {
        chatbotMapper.updateUnansweredStatus(id, "rejected");
        return ResponseEntity.ok(Map.of("message", "거절 처리되었습니다."));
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
    public String mapToFaq(@RequestParam Long logId,
                           ChatbotFaqVO faqVO) {
        // 1. FAQ 등록
        faqVO.setIsActive(1);
        chatbotMapper.insertFaq(faqVO);
        Long newFaqId = faqVO.getFaqId();

        // 2. 미응답 로그에 FAQ 연결 + 처리 완료
        chatbotMapper.mapUnansweredToFaq(logId, newFaqId);

        return "redirect:/admin/chatbot/unanswered";
    }

    // 퀵메뉴 목록 화면
    @GetMapping("/quickmenu")
    public String quickMenuList(Model model) {
        model.addAttribute("menuList", chatbotMapper.getAdminQuickMenuList());
        return "admin/chatbot/quickmenu";
    }

    // 퀵메뉴 단건 조회 (수정 모달 Ajax)
    @GetMapping("/quickmenu/{id}")
    @ResponseBody
    public ResponseEntity<ChatbotQuickMenuVO> getQuickMenu(
            @PathVariable("id") Long id) {
        ChatbotQuickMenuVO menu = chatbotMapper.getQuickMenuById(id);
        if (menu == null) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(menu);
    }

    // 퀵메뉴 등록
    @PostMapping("/quickmenu")
    public String insertQuickMenu(ChatbotQuickMenuVO menuVO) {
        menuVO.setIsActive(1);
        chatbotMapper.insertQuickMenu(menuVO);
        return "redirect:/admin/chatbot/quickmenu";
    }

    // 퀵메뉴 수정
    @PostMapping("/quickmenu/{id}")
    public String updateQuickMenu(@PathVariable("id") Long id,
                                  ChatbotQuickMenuVO menuVO) {
        menuVO.setMenuId(id);
        chatbotMapper.updateQuickMenu(menuVO);
        return "redirect:/admin/chatbot/quickmenu";
    }

    // 퀵메뉴 삭제
    @PostMapping("/quickmenu/{id}/delete")
    @ResponseBody
    public ResponseEntity<Map<String, String>> deleteQuickMenu(
            @PathVariable("id") Long id) {
        chatbotMapper.deleteQuickMenu(id);
        return ResponseEntity.ok(Map.of("message", "삭제되었습니다."));
    }

    // 통계 화면
    @GetMapping("/stats")
    public String stats(Model model) {
        // 채팅 기본 통계
        Map<String, Object> chatStats = chatbotMapper.getChatStats();
        model.addAttribute("chatStats", chatStats);

        // 날짜별 대화 건수 (최근 14일)
        List<Map<String, Object>> daily = chatbotMapper.getDailyMessageStats();
        model.addAttribute("dailyStats", daily);

        // 미응답 질문 → 키워드 빈도 집계 (앱 레이어)
        List<String> rawQuestions = chatbotMapper.getUnansweredKeywords();
        Map<String, Long> keywordMap = buildKeywordFreq(rawQuestions);
        model.addAttribute("keywords", keywordMap);

        // 미응답 통계
        Map<String, Object> unansweredStats = chatbotMapper.getUnansweredStats();
        model.addAttribute("unansweredStats", unansweredStats);

        return "admin/chatbot/stats";
    }

    // private: 키워드 빈도 집계
    private Map<String, Long> buildKeywordFreq(List<String> questions) {
        Map<String, Long> freq = new java.util.LinkedHashMap<>();
        // 불용어 목록
        java.util.Set<String> stopWords = new java.util.HashSet<>(java.util.Arrays.asList(
                "을","를","이","가","은","는","에","의","으로","로","와","과","도","에서",
                "합니다","합니까","인가요","건가요","알려주세요","어떻게","무엇","뭔가요",
                "있나요","인지","어디","어떤","하는","하면","할","해서","해요","하세요"
        ));
        for (String q : questions) {
            String[] tokens = q.replaceAll("[^가-힣a-zA-Z0-9\\s]", " ").split("\\s+");
            for (String t : tokens) {
                t = t.trim();
                if (t.length() < 2 || stopWords.contains(t)) continue;
                freq.merge(t, 1L, Long::sum);
            }
        }
        // 빈도 내림차순 정렬 후 TOP 20
        return freq.entrySet().stream()
                .sorted((a, b) -> Long.compare(b.getValue(), a.getValue()))
                .limit(20)
                .collect(java.util.stream.Collectors.toMap(
                        Map.Entry::getKey, Map.Entry::getValue,
                        (e1, e2) -> e1, java.util.LinkedHashMap::new));
    }
}
