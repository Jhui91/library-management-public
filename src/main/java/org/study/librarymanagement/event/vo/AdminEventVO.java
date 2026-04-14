package org.study.librarymanagement.event.vo;

import lombok.Data;
import org.springframework.web.multipart.MultipartFile;

import java.time.LocalDateTime;

@Data
public class AdminEventVO {
    private Long eventId;
    private String title;
    private String description;
    private String posterImage;
    private String location;
    private String category;
    private String startAt;
    private String endAt;
    private Integer capacity;
    private Integer isActive;
    private Long createdBy;
    private LocalDateTime createdAt;
    private int currentApply;

    private MultipartFile posterImageFile;

    private long dday; // ← 추가
}


