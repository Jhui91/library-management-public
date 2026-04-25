package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.vo.notificationsVO;

import java.util.List;
import java.util.Map;

@Mapper
public interface AdminNotificationMapper {

    List<String> selectOverdueUserIds();

    List<Map<String, Object>> selectOverdueUserDetails();

    List<String> selectAllActiveUserIds();

    void insertNotification(@Param("userId") String userId,
                            @Param("type") String type,
                            @Param("title") String title,
                            @Param("message") String message,
                            @Param("relatedId") String relatedId,
                            @Param("relatedType") String relatedType);

    List<notificationsVO> selectNotificationLog();

    int countTodayNotification(@Param("userId") String userId,
                               @Param("type") String type);

    List<notificationsVO> selectUserNotifications(@Param("userId") String userId);

    int countUnreadNotifications(@Param("userId") String userId);

    void markNotificationAsRead(@Param("notiId") Long notiId,
                                @Param("userId") Long userId);

    notificationsVO selectNotificationDetail(@Param("notiId") Long notiId,
                                             @Param("userId") Long userId);

    List<Map<String, Object>> selectDueSoonLoans();

    int countTodayDueSoonNotification(@Param("userId") String userId,
                                      @Param("loanId") String loanId);
}
