package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.vo.notificationsVO;

import java.util.List;

public interface AdminNotificationService {

    void sendOverdueNotifications();

    void sendSystemNotification(String userId, String title, String message);

    List<notificationsVO> getNotificationLog();
}
