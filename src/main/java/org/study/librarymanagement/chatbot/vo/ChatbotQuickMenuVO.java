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
    private Long menuId;
    private String label;
    private String linkUrl;
    private String icon;
    private int displayOrder;
    private int isActive;
    private String createdAt;
}
