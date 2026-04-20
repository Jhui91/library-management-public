package org.study.librarymanagement.admin.service;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.mapper.AdminNotificationMapper;
import org.study.librarymanagement.admin.vo.notificationsVO;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AdminNotificationServiceImpl implements AdminNotificationService {

    @Autowired
    private AdminNotificationMapper adminNotificationMapper;

    @Override
    @Transactional
    public void sendOverdueNotifications() {
        List<String> userIds = adminNotificationMapper.selectOverdueUserIds();

        for (String userId : userIds) {

            int alreadySent = adminNotificationMapper.countTodayNotification(userId,"loan_overdue");

            if (alreadySent > 0) {
                continue;
            }
            adminNotificationMapper.insertNotification(
                    userId,
                    "loan_overdue",
                    "도서 연체 알림",
                    "현재 대출중인 도서가 연체되엇습니다. 빠른 반납 부탁드립니다.",
                    null,
                    "loan"
            );
        }
    }

    @Override
    @Transactional
    public void sendSystemNotification(String userId, String title, String message) {
        if (userId == null || userId.isBlank()) {
            List<String> allUserIds = adminNotificationMapper.selectAllActiveUserIds();
            for (String id : allUserIds) {
                adminNotificationMapper.insertNotification(
                        id,
                        "system",
                        title,
                        message,
                        null,
                        "system"
                );
            }
        }else {
            adminNotificationMapper.insertNotification(
                    userId,
                    "system",
                    title,
                    message,
                    null,
                    "system"
            );
        }
    }

    @Override
    public List<notificationsVO> getNotificationLog() {
        return adminNotificationMapper.selectNotificationLog();
    }
}
