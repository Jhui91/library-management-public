package org.study.librarymanagement.chatbot.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ChatbotUnansweredLogVO {
    private Long logId;
    private String question;
    private String gptAnswer;
    private String userId;
    private Long mappedFaqId;
    private int isResolved;
    private String status;
    private String createdAt;
}
