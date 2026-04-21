package org.study.librarymanagement.admin.dto;

import lombok.Data;

@Data
public class RecommendedDto {

    private Long recId;
    private Long bookId;
    private String recType;
    private Integer displayOrder;
    private Integer isActive;
    private String title;
    private String author;
    private String isbn;
    private String image;
    private String status;
}
