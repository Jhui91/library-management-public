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
    private Long faq_id;
    private String question;
    private String description;
    private String answer;
    private String category;
    private int display_order;
    private int is_active;
    private String created_at;
}
