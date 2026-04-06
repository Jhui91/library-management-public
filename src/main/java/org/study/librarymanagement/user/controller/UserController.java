package org.study.librarymanagement.user.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.apache.catalina.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.study.librarymanagement.user.service.UserService;
import org.study.librarymanagement.user.vo.UserVO;

@Slf4j
@Controller
@RequestMapping("/user")
public class UserController {
    @Autowired
    private UserService userService;
    @Autowired
    private PasswordEncoder passwordEncoder;

    @PostMapping("/loginok")
    public String loginok(UserVO userVO, HttpSession session, Model model) {
        // 회원 검사
        UserVO uvo = userService.getUserDetail(userVO);
        if (uvo == null) {
            // 회원 정보 없음
            model.addAttribute("logInChk","fail");
            return "user/login";
        }else {
            // 회원정보 있음
            // 비밀번호가 검증
            if (passwordEncoder.matches(userVO.getPassword_hash(), uvo.getPassword_hash())) {
                // 로그인 성공
                session.setAttribute("logInChk","success");
                session.setAttribute("uvo", uvo);
                return "redirect:/home";
            }else {
                // 아이디는 있지만 비밀번호 틀림
                model.addAttribute("logInChk","fail");
                return "user/login";
            }
        }
    }



}
