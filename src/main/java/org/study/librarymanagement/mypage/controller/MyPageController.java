package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.study.librarymanagement.mypage.service.ProfileService;
import org.study.librarymanagement.user.vo.UserVO;

@Slf4j
@Controller
public class MyPageController {
    private final ProfileService profileService;

    public MyPageController(ProfileService profileService) {
        this.profileService = profileService;
    }

    @GetMapping("/mypage")
    public String myPage(HttpSession session, Model model) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        UserVO profile = profileService.getProfileList(uvo.getUserId());
        model.addAttribute("user", profile);
        model.addAttribute("uvo", uvo);
        return "/mypage/index";
//        try{
//            String logInChk =  (String) session.getAttribute("logInChk");
//            // 로그인 ok
//            if(logInChk.equals("ok")){
//                // 로그인한 사람의 정보
//                UserVO uvo = (UserVO) session.getAttribute("userVO");
//                // id로 db테이블에서 정보
//                List<ProfileVO> profileList = profileService.getProfileList(uvo.getUserId());
//                model.addAttribute("profileList", profileList);
//                model.addAttribute("uvo", uvo);
//                return "/mypage/profile";
//            }else {
//                model.addAttribute("logInChk", "false");
//                return "/mypage/login";
//            }
//        }catch(Exception e){
//            model.addAttribute("logInChk","false");
//            return "/mypage/index";
//        }
    }

    @GetMapping("/mypage/profile")
    public String myPageProfile(HttpSession session, Model model) {
        try{
            String logInChk =  (String) session.getAttribute("logInChk");
            if (logInChk == null) {
                return "redirect:/user/login";
            }
        }catch(Exception e){
            model.addAttribute("logInChk","false");
            return "/mypage/index";
        }
        return "/mypage/profile";
    }
}
