package org.study.librarymanagement.admin.service;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.mapper.AdminNotificationMapper;
import org.study.librarymanagement.admin.vo.notificationsVO;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class AdminNotificationServiceImpl implements AdminNotificationService {

    @Autowired
    private final AdminNotificationMapper adminNotificationMapper;

    @Override
    @Transactional
    public void sendOverdueNotifications() {
        List<String> userIds = adminNotificationMapper.selectOverdueUserIds();

        for (String userId : userIds) {
            if (adminNotificationMapper.countTodayNotification(userId, "loan_overdue") > 0) continue;
            adminNotificationMapper.insertNotification(
                    userId, "loan_overdue", "도서 연체 알림",
                    "현재 대출 중인 도서가 연체되었습니다. 빠른 반납 부탁드립니다.",
                    null, "loan"
            );
        }
    }

    @Override
    @Transactional
    public void sendDueSoonNotifications() {
        List<Map<String, Object>> loans = adminNotificationMapper.selectDueSoonLoans();
        for (Map<String, Object> loan : loans) {
            String userId  = String.valueOf(loan.get("userId"));
            String loanId  = String.valueOf(loan.get("loanId"));
            String title   = String.valueOf(loan.get("title"));
            Object remObj  = loan.get("remainingDays");
            int remaining  = remObj instanceof Number ? ((Number) remObj).intValue() : 0;

            if (adminNotificationMapper.countTodayDueSoonNotification(userId, loanId) > 0) continue;

            String notiTitle, message;
            if (remaining == 0) {
                notiTitle = "도서 반납 마감일 알림";
                message   = "'" + title + "' 도서의 반납 마감일이 오늘입니다. 오늘 중으로 반납해 주세요.";
            } else {
                notiTitle = "도서 반납일 임박 알림";
                message = "'" + title + "' 도서의 반납 예정일이 " + remaining + "일 남았습니다.";
            }
            adminNotificationMapper.insertNotification(userId, "loan_due", notiTitle, message, loanId, "loan");
        }
    }

    @Override
    @Transactional
    public void sendSystemNotification(String userId, String title, String message) {
        if (userId == null || userId.isBlank()) {
            List<String> allUserIds = adminNotificationMapper.selectAllActiveUserIds();
            for (String id : allUserIds) {
                adminNotificationMapper.insertNotification(id, "system", title, message, null, "system");
            }
        } else {
            adminNotificationMapper.insertNotification(userId, "system", title, message, null, "system");
        }
    }

    @Override
    public void sendEventNotification(String userId, String type, String title, String message,
                                      String relatedId, String relatedType) {
        adminNotificationMapper.insertNotification(userId, type, title, message, relatedId, relatedType);
    }

    @Override
    public void sendGradeChangeNotification(String userId, String oldGrade, String newGrade) {
        String oldLabel  = gradeLabel(oldGrade);
        String newLabel  = gradeLabel(newGrade);
        String oldLimits = gradeLimits(oldGrade);
        String newLimits = gradeLimits(newGrade);
        String message = "회원 등급이 " + oldLabel + "에서 " + newLabel + "으로 변경되었습니다.\n"
                + "변경 전: " + oldLimits + "\n변경 후: " + newLimits;
        adminNotificationMapper.insertNotification(userId, "grade_change", "회원 등급 변경 안내", message, null, "system");
    }

    private String gradeLabel(String grade) {
        return "associate".equals(grade) ? "준회원" : "정회원";
    }

    private String gradeLimits(String grade) {
        return "associate".equals(grade) ? "대출 3권 / 7일" : "대출 5권 / 14일";
    }

    @Override
    public List<Map<String, Object>> getOverdueUserDetails() {
        return adminNotificationMapper.selectOverdueUserDetails();
    }

    @Override
    public List<notificationsVO> getNotificationLog() {
        return adminNotificationMapper.selectNotificationLog();
    }

    @Override
    public List<notificationsVO> getUserNotifications(String userId) {
        return adminNotificationMapper.selectUserNotifications(userId);
    }

    @Override
    public int getUnreadNotificationCount(String userId) {
        return adminNotificationMapper.countUnreadNotifications(userId);
    }

    @Override
    @Transactional
    public void markNotificationAsRead(Long notiId, Long userId) {
        adminNotificationMapper.markNotificationAsRead(notiId, userId);
    }

    @Override
    public notificationsVO getNotificationDetail(Long notiId, Long userId) {
        return adminNotificationMapper.selectNotificationDetail(notiId, userId);
    }
}
