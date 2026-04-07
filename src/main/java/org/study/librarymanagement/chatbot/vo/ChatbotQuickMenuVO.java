package org.study.librarymanagement.chatbot.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ChatbotQuickMenuVO {
    private Long menu_id;
    private String label;
    private String link_url;
    private String icon;
    private int display_order;
    private int is_active;
    private String created_at;
}
