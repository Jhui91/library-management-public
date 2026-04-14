package org.study.librarymanagement.book.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.book.entity.Book;

import java.util.List;

@Mapper
public interface BookMapper {
    Book findById(Long bookId);
    Book findByIsbn(String isbn);
    void insert(Book book);
    List<Book> searchTop5(String keyword);

    int updateBookStatus(@Param("bookId") Long bookId, @Param("status") String status);
}

