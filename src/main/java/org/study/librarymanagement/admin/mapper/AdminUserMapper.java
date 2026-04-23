package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.dto.AdminUserSearchRequest;

import java.util.List;
import java.util.Map;

@Mapper
public interface AdminUserMapper {
    int countAll();
    int countNewThisMonth();
    List<Map<String, Object>> getUserCountByDayOfWeek();

    List<Map<String, Object>> findUsers(AdminUserSearchRequest req);
    int countUsers(AdminUserSearchRequest req);
    void updateUserStatus(@Param("userId") String userId,
                          @Param("status") String status,
                          @Param("isDeleted") int isDeleted);
    List<Map<String, Object>> findAllUsersForExcel();
    void updateUserFromExcel(Map<String, Object> params);

    int countActiveLoans(@Param("userId") String userId);
    void cancelReservations(@Param("userId") String userId);
    void cancelWishlist(@Param("userId") String userId);
    void updateUserFromExcel(@Param("userId") String userId,
                             @Param("grade") String grade,
                             @Param("status") String status);

    void updateUser(Map<String, String> form);
}
