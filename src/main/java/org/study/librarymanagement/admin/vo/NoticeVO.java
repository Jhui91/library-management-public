package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class NoticeVO {
    private String notice_id, title, description, category,
            is_featured, view_count, is_active, created_by, created_at;
}
