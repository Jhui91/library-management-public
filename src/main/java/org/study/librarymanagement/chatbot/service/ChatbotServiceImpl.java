package org.study.librarymanagement.chatbot.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.chatbot.mapper.ChatbotMapper;
import org.study.librarymanagement.chatbot.vo.ChatMessageVO;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;
import org.study.librarymanagement.chatbot.vo.ChatbotQuickMenuVO;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Service
public class ChatbotServiceImpl implements ChatbotService {
    @Autowired
    private ChatbotMapper chatbotMapper;

    @Autowired
    private ChatGPTService chatGPTService;

    // 도서관 시스템 프롬프트 ---------------------------------------------
    private static final String SYSTEM_PROMPT =
            "당신은 국립중앙도서관의 AI 사서 '나비'입니다.\n" +
                    "도서관 이용 안내, 도서 추천, 대출·반납·예약 안내를 친절하게 도와주세요.\n" +
                    "답변은 반드시 한국어로 하며, 간결하고 명확하게 답변해 주세요.\n" +
                    "도서관과 관련 없는 질문에는 '도서관 관련 질문만 답변드릴 수 있어요 😊'라고 안내하세요.\n" +
                    "개인정보, 기업 기밀 등 민감 정보는 입력하지 말라고 안내하세요.";

    // -----------------------------------------------------------------

    @Override
    public List<ChatMessageVO> getChatList(String userId, String conversationId) {
        ChatMessageVO param = new ChatMessageVO();
        param.setUser_id(userId);
        param.setConversation_id(conversationId);
        return chatbotMapper.getChatList(param);
    }

    @Override
    public String sendMessage(String userId, String conversationId, String userMessage) {

        // 1. 사용자 메시지 DB 저장
        ChatMessageVO userVO = new ChatMessageVO();
        userVO.setUser_id(userId);
        userVO.setConversation_id(conversationId);
        userVO.setRole("user");
        userVO.setContent(userMessage);
        chatbotMapper.insertChat(userVO);

        // 2. FAQ 키워드 매칭 시도 (GPT 호출 전 빠른 응답)
        ChatbotFaqVO faq = chatbotMapper.findFaqByKeyword(userMessage);
        if (faq != null) {
            // FAQ 답변 저장
            saveAssistantAnswer(userId, conversationId, faq.getAnswer());
            return faq.getAnswer();
        }

        // 3. 대화 이력 조회 (문맥 유지)
        List<ChatMessageVO> history = chatbotMapper.getChatList(userVO);

        // 4. GPT API 호출용 messages 구성
        List<Map<String, String>> messages = new ArrayList<>();

        // 시스템 프롬프트 (도서관 AI 사서 역할 지정)
        Map<String, String> systemMsg = new HashMap<>();
        systemMsg.put("role", "system");
        systemMsg.put("content", SYSTEM_PROMPT);
        messages.add(systemMsg);

        // 이전 대화 이력 추가 (문맥 이해용)
        for (ChatMessageVO vo : history) {
            Map<String, String> msg = new HashMap<>();
            msg.put("role", vo.getRole());
            msg.put("content", vo.getContent());
            messages.add(msg);
        }

        // 5. GPT API 호출
        String answer;
        try {
            answer = chatGPTService.chat(messages);
        } catch (Exception e) {
            log.error("ChatGPT API 오류: {}", e.getMessage());
            // 미응답 로그 저장
            chatbotMapper.insertUnansweredLog(userMessage, userId);
            answer = "죄송해요, 잠시 오류가 발생했어요. 다시 시도해 주세요. 🙏";
        }

        // 6. GPT 답변 DB 저장
        saveAssistantAnswer(userId, conversationId, answer);

        return answer;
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

    // private

    private void saveAssistantAnswer(String userId, String conversationId, String content) {
        ChatMessageVO answerVO = new ChatMessageVO();
        answerVO.setUser_id(userId);
        answerVO.setConversation_id(conversationId);
        answerVO.setRole("assistant");
        answerVO.setContent(content);
        chatbotMapper.insertChat(answerVO);
    }
}
