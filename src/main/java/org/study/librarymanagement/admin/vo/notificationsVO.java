package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class notificationsVO {
    private String notiId, userId, TYPE, title, message,
            isRead, relatedId, relatedType, createdAt;
}
