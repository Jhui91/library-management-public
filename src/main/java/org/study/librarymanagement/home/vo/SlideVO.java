package org.study.librarymanagement.home.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class SlideVO {
    private Integer slideId;
    private String subtitle;
    private String title;
    private String description;
    private String imageUrl;
    private Integer bgIndex;
    private Integer sortOrder;
    private Integer isActive;
    private String createdAt;
}
