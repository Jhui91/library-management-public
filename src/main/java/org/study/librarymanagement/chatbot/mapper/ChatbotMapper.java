package org.study.librarymanagement.chatbot.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.chatbot.vo.ChatMessageVO;
import org.study.librarymanagement.chatbot.vo.ChatbotFaqVO;
import org.study.librarymanagement.chatbot.vo.ChatbotQuickMenuVO;

import java.util.List;
import java.util.Map;

@Mapper
public interface ChatbotMapper {
    /* 대화 이력 */
    List<ChatMessageVO> getChatList(ChatMessageVO param);
    void insertChat(ChatMessageVO chatVO);
    void clearChat(@Param("userId") String userId,
                   @Param("conversationId") String conversationId);

    /* FAQ (사용자용) */
    List<ChatbotFaqVO> getFaqList();
    ChatbotFaqVO findFaqByKeyword(@Param("keyword") String keyword);
    List<ChatbotFaqVO> getFaqListByCategory(@Param("category") String category);

    /* 미응답 로그 */
    void insertUnansweredLog(@Param("question") String question,
                             @Param("gptAnswer") String gptAnswer,
                             @Param("userId") String userId);
    void insertFeedbackLog(@Param("question") String question,
                           @Param("gptAnswer") String gptAnswer,
                           @Param("userId") String userId);
    void updateUnansweredStatus(@Param("logId") Long logId,
                                @Param("status") String status);

    /* 퀵메뉴 */
    List<ChatbotQuickMenuVO> getQuickMenuList();

    /* 관리자 FAQ */
    List<ChatbotFaqVO> getAdminFaqList(Map<String, Object> params);
    ChatbotFaqVO getFaqById(@Param("faqId") Long faqId);
    void insertFaq(ChatbotFaqVO faqVO);
    void updateFaq(ChatbotFaqVO faqVO);
    void deleteFaq(@Param("faqId") Long faqId);

    /* 관리자 미응답 로그 */
    List<Map<String, Object>> getAdminUnansweredList(Map<String, Object> params);
    Map<String, Object> getUnansweredStats();
    void resolveUnanswered(@Param("logId") Long logId);
    void mapUnansweredToFaq(@Param("logId") Long logId,
                            @Param("faqId") Long faqId);

    /* 관리자 퀵메뉴 CRUD */
    List<ChatbotQuickMenuVO> getAdminQuickMenuList();
    ChatbotQuickMenuVO getQuickMenuById(@Param("menuId") Long menuId);
    void insertQuickMenu(ChatbotQuickMenuVO menuVO);
    void updateQuickMenu(ChatbotQuickMenuVO menuVO);
    void deleteQuickMenu(@Param("menuId") Long menuId);

    /* 관리자 통계 */
    List<String> getUnansweredKeywords();
    List<Map<String, Object>> getDailyMessageStats();
    Map<String, Object> getChatStats();

    /* 도서 DB 연동 (챗봇 답변용) */
    List<Map<String, Object>> searchBooksForChat(@Param("keyword") String keyword);
    List<Map<String, Object>> getRecommendedBooksForChat();
    List<Map<String, Object>> getNewBooksForChat();
    List<Map<String, Object>> checkBookAvailability(@Param("keyword") String keyword);
    List<Map<String, Object>> getPopularBooksForChat();
    List<Map<String, Object>> getBooksByCategoryForChat(@Param("category") String category);
    List<Map<String, Object>> getRecommendBooksForUser();

    List<Map<String, Object>> getUserLoansForChat(@Param("userId") String userId);
    List<Map<String, Object>> getUserReservationsForChat(@Param("userId") String userId);
}
