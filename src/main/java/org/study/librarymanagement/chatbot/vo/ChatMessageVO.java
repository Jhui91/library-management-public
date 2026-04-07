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
    private Long chat_idx;
    private String user_id;
    private String conversation_id;
    private String role;
    private String content;
    private String created_at;
}
