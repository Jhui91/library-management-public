package org.study.librarymanagement.external.naver.dto;

import lombok.Getter;
import lombok.Setter;
import java.util.List;

@Getter
@Setter
public class NaverBookDto {
    private List<Item> items;

    @Getter
    @Setter
    public static class Item {
        private String title;
        private String author;
        private String publisher;
        private String isbn;
        private String pubdate;
        private String description;
        private String image;
    }
}