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
    private String noti_id,
    user_id,
    TYPE,
    title,
    message,
    is_read,
    related_id,
    related_type,
    created_at,
    fk_noti_user;
}
