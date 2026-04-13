package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AdminRequestMapper {
    int countPendingRequests();
}
