package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class eventsVO {
    private String 	event_id,
    title,
    description,
    poster_image ,
    location,
    category,
    is_featured,
    view_count,
    start_at ,
    end_at,
    capacity,
    is_active,
    created_by,
    created_at,
    fk_event_user;
}
