package org.study.librarymanagement.book.dto;

import lombok.Builder;
import lombok.Getter;
import org.study.librarymanagement.book.entity.Book;

@Getter
@Builder
public class BookDetailResponse {

    private Long bookId;

    private String title;
    private String author;
    private String publisher;
    private String pubdate;
    private String isbn;

    private String category;
    private String materialType;

    private String callNumber;
    private String location;

    private Integer totalCopies;
    private Integer availableCopies;
    private Integer loanCount;

    private String status;
    private String image;
    private String description;
    private String link;

    private boolean hasDescription;
    private boolean hasLink;

    public static BookDetailResponse of(Book book) {
        return BookDetailResponse.builder()
                .bookId(book.getBookId())
                .title(book.getTitle())
                .author(book.getAuthor())
                .publisher(book.getPublisher())
                .pubdate(book.getPubdate())
                .isbn(book.getIsbn())
                .category(book.getCategory())
                .materialType(book.getMaterialType())
                .callNumber(book.getCallNumber())
                .location(book.getLocation())
                .totalCopies(book.getTotalCopies())
                .availableCopies(book.getAvailableCopies())
                .loanCount(book.getLoanCount())
                .status(book.getStatus())
                .image(book.getImage())
                .description(book.getDescription())
                .link(book.getLink())
                .hasDescription(book.getDescription() != null && !book.getDescription().isEmpty())
                .hasLink(book.getLink() != null && !book.getLink().isEmpty())
                .build();
    }
}