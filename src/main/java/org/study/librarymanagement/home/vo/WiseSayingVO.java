package org.study.librarymanagement.home.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class WiseSayingVO {
    private Integer id;
    private String english;
    private String korean;
    private String authorName;
    private String contentTitle;
    private String publicationYear;
    private String country;
}
