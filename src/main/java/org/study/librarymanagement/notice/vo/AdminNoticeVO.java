package org.study.librarymanagement.notice.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class AdminNoticeVO {
    private Long          noticeId;    // bigint, PK
    private String        title;       // varchar(200)
    private String        description; // text
    private String        category;    // enum('notice','announcement')
    private Integer       isFeatured = 0; // 0 또는 1
    private Integer       viewCount;   // int, default 0
    private Integer       isActive;    // tinyint(1), default 1
    private Long          createdBy;   // bigint (관리자 ID)
    private LocalDateTime createdAt;   // datetime
    public long getNoticeId() { return noticeId; }
    public void setNoticeId(long noticeId) { this.noticeId = noticeId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public int getViewCount() { return viewCount; }
    public void setViewCount(int viewCount) { this.viewCount = viewCount; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }



}