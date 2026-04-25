package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.vo.notificationsVO;

import java.util.List;
import java.util.Map;

public interface AdminNotificationService {

    void sendOverdueNotifications();

    void sendSystemNotification(String userId, String title, String message);

    List<notificationsVO> getNotificationLog();

    List<notificationsVO> getUserNotifications(String userId);

    int getUnreadNotificationCount(String userId);

    void markNotificationAsRead(Long notiId, Long userId);

    notificationsVO getNotificationDetail(Long notiId, Long userId);

    void sendDueSoonNotifications();

    /* 이벤트 발생 시 단건 알림 발송 */
    void sendEventNotification(String userId, String type, String title, String message,
                               String relatedId, String relatedType);

    void sendGradeChangeNotification(String userId, String oldGrade, String newGrade);

    List<Map<String, Object>> getOverdueUserDetails();
}
