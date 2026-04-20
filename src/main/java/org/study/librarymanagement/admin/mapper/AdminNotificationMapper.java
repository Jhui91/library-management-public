package org.study.librarymanagement.admin.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.admin.vo.notificationsVO;

import java.util.List;

@Mapper
public interface AdminNotificationMapper {

    List<String> selectOverdueUserIds();

    List<String> selectAllActiveUserIds();

    void insertNotification(@Param("userId") String userId,
                            @Param("type") String type,
                            @Param("title") String title,
                            @Param("message")  String message,
                            @Param("relatedId") String relatedId,
                            @Param("relatedType")  String relatedType);

    List<notificationsVO> selectNotificationLog();

    int countTodayNotification(@Param("userId") String userId,
                               @Param("type") String type);
}
