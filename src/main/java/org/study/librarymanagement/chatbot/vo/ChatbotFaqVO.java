package org.study.librarymanagement.chatbot.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ChatbotFaqVO {
    private Long faqId;
    private String question;
    private String description;
    private String answer;
    private String category;
    private int displayOrder;
    private int isActive;
    private String createdAt;
}
