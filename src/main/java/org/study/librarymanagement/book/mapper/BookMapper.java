package org.study.librarymanagement.book.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.book.dto.AdminBookSearchRequest;
import org.study.librarymanagement.book.entity.Book;

import java.util.List;

@Mapper
public interface BookMapper {
    Book findById(Long bookId);
    Book findByIsbn(String isbn);
    void insert(Book book);
    List<Book> searchTop5(String keyword);

    // 관리자용
    List<Book> findAdminBooks(AdminBookSearchRequest req);

    int countAdminBooks(AdminBookSearchRequest req);

    void insertAdminBook(Book book);

    void updateAdminBook(Book book);

    void softDeleteBook(Long bookId);

    int updateBookStatus(@Param("bookId") Long bookId, @Param("status") String status);

    void decreaseAvailableCopies(Long bookId);

    void increaseAvailableCopies(Long bookId);

    void incrementCopies(Long bookId);

    void insertRequestBook(Book book);

    List<Book> findAllBooksForExcel();

    void updateBookFromExcel(Book book);
}

