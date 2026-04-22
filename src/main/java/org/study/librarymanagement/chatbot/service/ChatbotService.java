package org.study.librarymanagement.chatbot.service;

import org.study.librarymanagement.chatbot.vo.ChatMessageVO;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;
import org.study.librarymanagement.chatbot.vo.ChatbotQuickMenuVO;

import java.util.List;
import java.util.Map;

public interface ChatbotService {
    /* 대화 이력 조회 */
    List<ChatMessageVO> getChatList(String userId, String conversationId);

    /* 사용자 메시지 저장 → GPT 호출 → 답변 저장 */
    Map<String, Object> sendMessage(String userId, String conversationId, String userMessage);

    /* 대화 초기화 */
    void clearChat(String userId, String conversationId);

    /* FAQ 퀵버튼 목록 */
    List<ChatbotFaqVO> getFaqList();

    /* category 필터 FAQ */
    List<ChatbotFaqVO> getFaqListByCategory(String category);

    /* 도서 추천 목록 */
    List<Map<String, Object>> getRecommendBooks();

    /* 퀵메뉴 목록 */
    List<ChatbotQuickMenuVO> getQuickMenuList();

    /* 미응답 저장 */
    void saveFeedback(String userId, String question, String gptAnswer);
}
