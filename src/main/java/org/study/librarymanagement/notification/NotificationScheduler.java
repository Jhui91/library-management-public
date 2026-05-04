package org.study.librarymanagement.notification;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.study.librarymanagement.admin.service.AdminNotificationService;
import org.study.librarymanagement.loan.service.LoanService;

@Slf4j
@Component
@RequiredArgsConstructor
public class NotificationScheduler {

    private final AdminNotificationService adminNotificationService;
    private final LoanService loanService;

    /* 매일 오전 8시: 연체 동기화 → 연체 알림 → 반납임박 알림 */
    @Scheduled(cron = "0 0 8 * * *", zone = "Asia/Seoul")
    public void sendDailyNotifications() {
        log.info("[Scheduler] 일일 알림 발송 시작");
        loanService.syncOverdueStatus();
        adminNotificationService.sendOverdueNotifications();
        adminNotificationService.sendDueSoonNotifications();
        log.info("[Scheduler] 일일 알림 발송 완료");
    }
}
