package org.study.librarymanagement.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;
import org.study.librarymanagement.user.vo.UserVO;

public class AdminInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false);
        UserVO uvo = (session != null)
                ? (UserVO) session.getAttribute("uvo")
                : null;

        // 비로그인 또는 admin 권한 없음
        if (uvo == null || !"admin".equals(uvo.getRole())) {
            String requestedWith = request.getHeader("X-Requested-With");
            if ("XMLHttpRequest".equals(requestedWith)) {
                response.setStatus(HttpServletResponse.SC_FORBIDDEN);
                response.getWriter().write("{\"error\":\"관리자 권한이 필요합니다.\"}");
                return false;
            }
            response.sendRedirect(request.getContextPath() + "/");
            return false;
        }
        return true;
    }
}
