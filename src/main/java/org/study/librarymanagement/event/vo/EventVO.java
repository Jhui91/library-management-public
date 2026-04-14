package org.study.librarymanagement.event.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.web.multipart.MultipartFile;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class EventVO {
    private Long eventId;
    private String title;
    private String description;
    private String posterImage;
    private String location;
    private String startAt;
    private String endAt;
    private Integer capacity;
    private int viewCount;
    private int isActive;
    private Long createdBy;
    private String createdAt;

    private MultipartFile posterImageFile;

    private int dday;
}
