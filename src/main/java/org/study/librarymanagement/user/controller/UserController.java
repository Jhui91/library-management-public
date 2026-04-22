package org.study.librarymanagement.user.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.user.service.*;
import org.study.librarymanagement.user.vo.KakaoUserVO;
import org.study.librarymanagement.user.vo.NaverUserVO;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.HashMap;
import java.util.Map;

@Slf4j
@Controller
@RequestMapping("/user")
public class UserController {
    @Autowired
    private UserService userService;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Autowired
    private EmailVerificationService emailVerificationService;

    @GetMapping("/login")
    public String login() {return "user/login";}

    @GetMapping("/join")
    public String join() {return "user/join";}

    @GetMapping("/kakaologin")
    public String kakaologin(HttpServletRequest request, HttpSession session) {
        session.removeAttribute("uvo");
        session.removeAttribute("kakaoAccessToken");
        try{
            // 인증코드 요청 성공 -> request 에
            String code = request.getParameter("code");
            //log.info("요청코드 : {}", code);

            // 인가코드를 가지고 AccessToken 요청하는 메서드 호출
            String accessToken = KakaologinUtil.getAccessToken(code);
            //log.info("accessToken:{}", accessToken);

            // 로그아웃 위해 session에 accessToken 저장
            session.setAttribute("kakaoAccessToken", accessToken);

            // accessToken 으로 사용자 정보 요청하느 메서드 호출
            // vo 형태
            KakaoUserVO kakaoUserVO = KakaologinUtil.getUserInfo(accessToken);

            // 전화번호나 email로 기존 회원 여부 조회
            // 전화번호로 기존 회원 조회
            String mobile = kakaoUserVO.getKakao_account().getPhone_number();
            String phone = mobile.replaceAll("\\+82\\s?","0").trim();
//            String address = kakaoUserVO.getKakao_account().getShipping_address();

            // 전화번호 기존 회원 조회
            UserVO userVO = userService.findByPhoneNumber(phone);
            if (userVO != null) {
                // 일반 기존 회원이면 수정
                // kakao로 로그인
//                if (address != null && !address.isEmpty()) {
//                    userVO.setAddress(address);
//                }
                userVO.setSnsProvider("kakao");
                userVO.setSnsEmail(kakaoUserVO.getKakao_account().getEmail());
                userService.updateSnsInfo(userVO);
            }else{
                // 신규 회원 삽입
                userVO = new UserVO();
                userVO.setUserId(kakaoUserVO.getId());
                userVO.setName(kakaoUserVO.getKakao_account().getName());
                userVO.setPhone(phone);
                userVO.setEmail(kakaoUserVO.getKakao_account().getEmail());
//                if (address != null && !address.isEmpty()) {
//                    userVO.setAddress(address);
//                }
                userVO.setSnsProvider("kakao");
//                if (address != null && address.contains("서울")) {
//                    userVO.setGrade("regular");
//                } else {
//                    userVO.setGrade("associate");
//                }
                userService.getUserSnsJoinOK(userVO);
            }
            session.setAttribute("logInChk", "ok");
            session.setAttribute("uvo", userVO);
            return "redirect:/";
        } catch (Exception e) {
            log.info("kakaologin error : {}", e.getMessage());
            return "user/login";
        }
    }

    @GetMapping("/naverlogin")
    public String naverlogin(HttpServletRequest request, HttpSession session) {
        session.removeAttribute("uvo");
        session.removeAttribute("naverAccessToken");
        try{
            String code = request.getParameter("code");
            String state = request.getParameter("state");
            log.info("code={}, state={}", code, state);

            // 인가코드를 가지고 AccessToken 요청하는 메서드 호출
            String accessToken = NaverUtil.getAccessToken(code,state);
            log.info("accessToken:{}", accessToken);

            // 로그아웃 위해 session에 accessToken 저장
            session.setAttribute("naverAccessToken", accessToken);

            // accessToken 을 가지고 사용자 정보 요청하는 메서드 호출
            // 결과는 vo형태로
            NaverUserVO naverUserVO = NaverUtil.getUserInfo(accessToken);

            String phone = naverUserVO.getResponse().getMobile();
            // 전화번호로 기존회원 조회
            UserVO userVO = userService.findByPhoneNumber(phone);
            if (userVO != null) {
                userVO.setSnsProvider("naver");
                userVO.setSnsEmail(naverUserVO.getResponse().getEmail());
                userService.updateSnsInfo(userVO);
            }else {
                userVO = new UserVO();
                userVO.setName(naverUserVO.getResponse().getName());
                userVO.setPhone(phone);
                userVO.setEmail(naverUserVO.getResponse().getEmail());
                userVO.setSnsProvider("naver");
                userService.getUserSnsJoinOK(userVO);
            }
            session.setAttribute("logInChk", "ok");
            session.setAttribute("uvo", userVO);
            return "redirect:/";
        }catch (Exception e){
            log.info("naverlogin error : {}", e.getMessage());
            return "user/login";
        }
    }

    @PostMapping("/loginok")
    public String loginok(UserVO userVO, HttpSession session, Model model) {
        //log.info("email: {}", userVO.getEmail());
        //log.info("password_hash 입력값: {}", userVO.getPasswordHash());

        UserVO uvo = userService.getUserDetail(userVO);
        //log.info("DB 조회 결과: {}", uvo);

        if (uvo == null) {
            model.addAttribute("errorMsg", "이메일 또는 비밀번호가 올바르지 않습니다.");
            return "user/login";
        }

        //log.info("DB password_hash: {}", uvo.getPasswordHash());
        boolean match = passwordEncoder.matches(userVO.getPasswordHash(), uvo.getPasswordHash());
        log.info("비밀번호 일치 여부: {}", match);

        if (match) {
            session.setAttribute("logInChk", "ok");
            session.setAttribute("uvo", uvo);
            return "redirect:/";
        }
        model.addAttribute("errorMsg", "이메일 또는 비밀번호가 올바르지 않습니다.");
        return "user/login";
    }

    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        System.out.println("logout 진입");
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        if (uvo != null) {
            if ("kakao".equals(uvo.getSnsProvider())) {
                String accessToken = (String) session.getAttribute("kakaoAccessToken");
                KakaologoutUtil.logoutByAccessToken(accessToken);
            } else if ("naver".equals(uvo.getSnsProvider())) {
                String accessToken = (String) session.getAttribute("naverAccessToken");
                NaverLogoutUtil.logoutByAccessToken(accessToken);
            }
        }
        session.invalidate();  // 로그인 정보, 소셜 로그인 토큰, 세션 초기화
        return "redirect:/";
    }

    @GetMapping("/check-email")
    @ResponseBody
    public Map<String, Boolean> checkEmail(@RequestParam String email) {
        boolean available = userService.checkEmail(email);
        Map<String, Boolean> result = new HashMap<>();
        result.put("available", available);
        return result;
    }

    // 인증코드 발송
    @PostMapping("/send-email-code")
    @ResponseBody
    public Map<String, Object> sendEmailCode(@RequestParam String email) {
        Map<String, Object> result = new HashMap<>();
        try {
            emailVerificationService.sendCode(email);
            result.put("success", true);
            result.put("message", "인증 코드가 발송되었습니다.");
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", e.getMessage());
        }
        return result;
    }

    // 인증코드 확인
    @PostMapping("/verify-email-code")
    @ResponseBody
    public Map<String, Object> verifyEmailCode(@RequestParam String email,
                                               @RequestParam String code) {
        Map<String, Object> result = new HashMap<>();
        boolean verified = emailVerificationService.verifyCode(email, code);
        if (verified) {
            result.put("success", true);
            result.put("message", "이메일 인증이 완료되었습니다.");
        } else {
            result.put("success", false);
            result.put("message", "인증 코드가 올바르지 않거나 만료되었습니다.");
        }
        return result;
    }

    @PostMapping("/joinok")
    public String joinok(UserVO userVO, Model model) {
        try{
            userVO.setPasswordHash(passwordEncoder.encode(userVO.getPasswordHash()));
            // 주소에 '서울' 포함 여부로 등급 결정
            String address = userVO.getAddress();
            if (address != null && address.contains("서울")) {
                userVO.setGrade("regular");
            } else {
                userVO.setGrade("associate");
            }

            int result = userService.getUserJoinOK(userVO);
                if (result > 0) {
                    return "redirect:/user/login";
                }else {
                    return "user/join";
                }
        }catch (Exception e){
            log.error("회원가입 오류 : {}", e.getMessage());
            model.addAttribute("errorMsg","회원가입 처리 중 오류가 발생했습니다.");
            return "user/join";
        }
    }
    @PostMapping("/verify")
    @ResponseBody
    public ResponseEntity<?> verify(@RequestBody Map<String, String> body,
                                    HttpSession session) {
        String password = body.get("password");
        UserVO loginUser = (UserVO) session.getAttribute("uvo");
        if (loginUser == null) {
            return ResponseEntity.status(401).build();
        }
        boolean match = passwordEncoder.matches(
                // 입력한 비밀번호, 암호화된 비밀번호 확인
                password,loginUser.getPasswordHash()
        );
        if (match) {
            return ResponseEntity.ok().build();
        } else {
            return ResponseEntity.status(401)
                    .body(Map.of("message", "비밀번호가 올바르지 않습니다."));
        }
    }

}
