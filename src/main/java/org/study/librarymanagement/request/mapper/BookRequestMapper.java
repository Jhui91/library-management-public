package org.study.librarymanagement.request.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.study.librarymanagement.request.entity.BookRequest;

import java.util.List;

@Mapper
public interface BookRequestMapper {

    void insertRequest(BookRequest request);

    List<BookRequest> findMyRequests(Long userId);
}