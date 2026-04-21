package org.study.librarymanagement.admin.dto;

import lombok.Data;

import java.util.List;

@Data
public class saveRecommendedDto {
    private String recType;
    private List<Long> bookIds;
}
