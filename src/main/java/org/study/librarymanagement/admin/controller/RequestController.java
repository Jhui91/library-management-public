package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.dto.RequestDto;
import org.study.librarymanagement.admin.service.AdminRequestService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;

@Controller
@RequestMapping("admin/requests")
@RequiredArgsConstructor
public class RequestController {

    @Autowired
    private AdminRequestService adminRequestService;

    //신청목록 조회
    @GetMapping
    public String requestList (@RequestParam(required = false) String status,
                              @RequestParam(required = false, name = "q")String keyword,
                              Model model) {

        List<RequestDto> requestList = adminRequestService.getRequestList(status, keyword);

        model.addAttribute("requestList", requestList);
        model.addAttribute("status", status);
        model.addAttribute("keyword", keyword);

        return "admin/requests";
    }
    // 승인 / 반려 / 발주 / 완료+도서연결
    @PostMapping("/{requestId}/status")
    public String updateRequestStatus(@PathVariable Long requestId,
                                      @RequestParam String status,
                                      @RequestParam(required = false) String adminNote,
                                      @RequestParam(required = false) Long linkedBookId,
                                      HttpSession session) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        Long userId = Long.valueOf(uvo.getUserId());

        switch (status) {
            case "approved" -> adminRequestService.approveRequest(requestId, adminNote, userId);
            case "rejected" -> adminRequestService.rejectRequest(requestId, adminNote, userId);
            case "ordered" -> adminRequestService.orderRequest(requestId, userId);
            case "completed" -> adminRequestService.completeRequest(requestId, linkedBookId, userId);
            default -> throw new IllegalArgumentException("잘못된 상태값입니다.");
        }

        return "redirect:/admin/requests";
    }

}
