package org.study.librarymanagement.notice.vo;

import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class NoticeVO {
    private Long noticeId;
    private String title;
    private String description;
    private String category;
    private Integer isFeatured;
    private Integer viewCount;
    private Integer isActive;
    private Long createdBy;
    private LocalDateTime createdAt;
}