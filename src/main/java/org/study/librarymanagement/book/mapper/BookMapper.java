package org.study.librarymanagement.book.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.book.entity.Book;

@Mapper
public interface BookMapper {
    void insert(Book book);
}