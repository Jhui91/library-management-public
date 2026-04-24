package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.mypage.dto.VerifyPwRequest;
import org.study.librarymanagement.mypage.service.MyPageService;
import org.study.librarymanagement.user.dto.UpdateProfileRequest;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;
import java.util.Map;

@Slf4j
@Controller
public class MyPageController {
    @Autowired
    private MyPageService myPageService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @GetMapping("/mypage")
    public String myPage(HttpSession session, Model model) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        if (uvo == null) {
            return "redirect:/user/login";
        }
        List<BookDto> recentLoans = myPageService.getRecentLoans(uvo);
        model.addAttribute("loanCount", myPageService.getCountLoan(uvo));
        model.addAttribute("reserveCount", myPageService.getCountReserve(uvo));
        model.addAttribute("wishCount", myPageService.getCountWish(uvo));
        model.addAttribute("requestCount", myPageService.getCountRequest(uvo));
        model.addAttribute("recentLoans", recentLoans);
        model.addAttribute("uvo", uvo);
        return "/mypage/index";
    }

    @GetMapping("/mypage/profile")
    public String myPageProfile(HttpSession session, Model model) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");

        if (uvo == null) {
            return "redirect:/user/login";
        }

        model.addAttribute("uvo", uvo);

        Boolean verified = (Boolean) session.getAttribute("pwVerified");
        model.addAttribute("pwVerified", verified != null && verified);

        return "/mypage/profile";
    }
        //        try{
//            String logInChk =  (String) session.getAttribute("logInChk");
//            if (logInChk == null) {
//                return "redirect:/user/login";
//            }
//        }catch(Exception e){
//            model.addAttribute("logInChk","false");
//            return "/mypage/index";
//        }
//        return "/mypage/profile";
//    }
    /* =========================
       비밀번호 검증 (AJAX)
       ========================= */
        @PostMapping("/mypage/verify")
        @ResponseBody
        public ResponseEntity<?> verify(
                @RequestBody VerifyPwRequest req,
                HttpSession session
        ) {
            UserVO uvo = (UserVO) session.getAttribute("uvo");

            if (!passwordEncoder.matches(req.getPassword(), uvo.getPasswordHash())) {
                return ResponseEntity.badRequest()
                        .body(Map.of("message", "비밀번호가 올바르지 않습니다."));
            }

            session.setAttribute("pwVerified", true);
            return ResponseEntity.ok().build();
        }

    /* =========================
       회원정보 수정
       ========================= */
    @PostMapping("/mypage/profile")
    public String update(
            @ModelAttribute UpdateProfileRequest form,
            HttpSession session,
            RedirectAttributes ra
    ) {
        UserVO loginUser = (UserVO) session.getAttribute("uvo");

        if (loginUser == null) {
            return "redirect:/user/login";
        }
        Boolean verified = (Boolean) session.getAttribute("pwVerified");
        if (verified == null || !verified) {
            ra.addFlashAttribute("errorMsg", "비밀번호 확인이 필요합니다.");
            return "redirect:/mypage/profile";
        }
        try {
            myPageService.updateProfile(loginUser.getUserId(), form);
            // 세션 갱신
            loginUser.setName(form.getName());
            loginUser.setPhone(form.getPhone());
            loginUser.setAddress(form.getAddress());
            // 비밀번호 변경 시 세션도 갱신
            if (form.getNewPassword() != null && !form.getNewPassword().trim().isEmpty()) {
                loginUser.setPasswordHash(passwordEncoder.encode(form.getNewPassword()));
            }
            session.setAttribute("uvo", loginUser);
            // grade 갱신
            String address = form.getAddress();
            if (address != null && address.contains("서울")) {
                loginUser.setGrade("regular");
            } else {
                loginUser.setGrade("associate");
            }
            session.setAttribute("uvo", loginUser);
            session.removeAttribute("pwVerified");
            session.removeAttribute("isTempPw");
            ra.addFlashAttribute("successMsg", "회원정보가 수정되었습니다.");
        } catch (Exception e) {
            ra.addFlashAttribute("errorMsg", "회원정보 수정 실패");
        }
        return "redirect:/mypage/profile";
    }
    @DeleteMapping("/mypage/profile")
    @ResponseBody
    public ResponseEntity<?> withdraw(HttpSession session) {
        UserVO loginUser = (UserVO) session.getAttribute("uvo");
        if (loginUser == null) {
            return ResponseEntity.status(401).build();
        }
        try {
            myPageService.withdraw(loginUser.getUserId());
            session.invalidate();
            return ResponseEntity.ok(Map.of("message", "탈퇴가 완료되었습니다."));
        } catch (Exception e) {
            return ResponseEntity.badRequest()
                    .body(Map.of("message", e.getMessage()));
        }
    }
}
