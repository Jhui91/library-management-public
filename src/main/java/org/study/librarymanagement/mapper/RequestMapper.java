package org.study.librarymanagement.mapper;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RequestMapper {
    int countPendingRequests();
}
