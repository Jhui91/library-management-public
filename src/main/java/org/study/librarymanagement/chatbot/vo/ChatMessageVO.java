package org.study.librarymanagement.chatbot.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ChatMessageVO {
    private Long chatIdx;
    private String userId;
    private String conversationId;
    private String role;
    private String content;
    private String cardData;
    private String createdAt;
}
