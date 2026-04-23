package org.study.librarymanagement.admin.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.dto.AdminUserSearchRequest;
import org.study.librarymanagement.admin.service.AdminUserService;
import org.study.librarymanagement.util.MaskingUtil;

import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/users")
public class AdminUsersController {

    private final AdminUserService adminUserService;

    @GetMapping
    public String list(@ModelAttribute AdminUserSearchRequest req, Model model) {
        Map<String, Object> result = adminUserService.getUserList(req);

        // Map으로 마스킹 처리
        List<Map<String, Object>> userList = (List<Map<String, Object>>) result.get("userList");
        if (userList != null) {
            userList.forEach(u -> {
                // 원본 값 별도 저장
                u.put("realName",  u.get("name"));
                u.put("realEmail", u.get("email"));
                u.put("realPhone", u.get("phone"));
                // 마스킹 처리
                u.put("name",  MaskingUtil.maskName((String) u.get("name")));
                u.put("email", MaskingUtil.maskEmail((String) u.get("email")));
            });
        }

        model.addAttribute("userList",    userList);
        model.addAttribute("totalCount",  result.get("totalCount"));
        model.addAttribute("totalPages",  result.get("totalPages"));
        model.addAttribute("currentPage", result.get("currentPage"));
        model.addAttribute("req", req);
        return "admin/users";
    }

    @PostMapping("/{id}/status")
    @ResponseBody
    public Map<String, Object> changeStatus(@PathVariable String id,
                                            @RequestParam String status) {
        try {
            if ("withdrawn".equals(status)) {
                adminUserService.withdrawUser(id);
            } else {
                adminUserService.changeUserStatus(id, status);
            }
            return Map.of("success", true, "message", "변경되었습니다.");
        } catch (IllegalStateException e) {
            return Map.of("success", false, "message", e.getMessage());
        }
    }

    @PostMapping("/{id}")
    @ResponseBody
    public Map<String, String> updateUser(@PathVariable String id,
                                          @RequestBody Map<String, String> form) {
        adminUserService.updateUser(id, form);
        return Map.of("message", "수정되었습니다.");
    }
}