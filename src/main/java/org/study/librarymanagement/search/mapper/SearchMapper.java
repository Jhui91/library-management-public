package org.study.librarymanagement.search.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.search.dto.SearchRequest;

import java.util.List;

@Mapper
public interface SearchMapper {
    List<Book> search(SearchRequest req);
    int count(SearchRequest req);
}