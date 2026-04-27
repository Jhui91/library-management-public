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

import static org.study.librarymanagement.util.MaskingUtil.maskEmail;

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
            // 전화번호 기존 회원 조회
            UserVO userVO = userService.findByPhoneNumber(phone);
            if (userVO != null) {
                // 일반 기존 회원이면 수정
                userVO.setSnsProvider("kakao");
                userVO.setSnsEmail(kakaoUserVO.getKakao_account().getEmail());
                userService.updateSnsInfo(userVO);
            }else{
                // 신규 회원 → 세션에 임시 저장 후 주소 입력 페이지로
                userVO = new UserVO();
                userVO.setUserId(kakaoUserVO.getId());
                userVO.setName(kakaoUserVO.getKakao_account().getName());
                userVO.setPhone(phone);
                userVO.setEmail(kakaoUserVO.getKakao_account().getEmail());
                userVO.setSnsProvider("kakao");
//                userService.getUserSnsJoinOK(userVO);
                session.setAttribute("snsJoinUser", userVO);
                return "redirect:/user/sns-join";
            }
            session.setAttribute("logInChk", "ok");
            session.setAttribute("uvo", userVO);
            userService.updateLastLoginAt(userVO.getUserId());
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
                session.setAttribute("snsJoinUser", userVO);
                return "redirect:/user/sns-join";
            }
            session.setAttribute("logInChk", "ok");
            session.setAttribute("uvo", userVO);
            userService.updateLastLoginAt(userVO.getUserId());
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

        // 정지 계정 차단
        if ("suspended".equals(uvo.getStatus())) {
            model.addAttribute("errorMsg", "정지된 계정입니다. 관리자에게 문의해 주세요.");
            return "user/login";
        }

        // 탈퇴 계정 차단
        if ("withdrawn".equals(uvo.getStatus()) || "1".equals(uvo.getIsDeleted())) {
            model.addAttribute("errorMsg", "탈퇴한 계정입니다.");
            return "user/login";
        }

        //log.info("DB password_hash: {}", uvo.getPasswordHash());
        boolean match = passwordEncoder.matches(userVO.getPasswordHash(), uvo.getPasswordHash());
        log.info("비밀번호 일치 여부: {}", match);

        if (match) {
            session.setAttribute("logInChk", "ok");
            session.setAttribute("uvo", uvo);
            userService.updateLastLoginAt(uvo.getUserId());
            // 임시 비밀번호로 로그인한 경우 플래그 설정
            String tempPwEmail = (String) session.getAttribute("tempPwEmail");
            if (tempPwEmail != null && tempPwEmail.equals(uvo.getEmail())) {
                session.setAttribute("isTempPw", true);
                session.removeAttribute("tempPwEmail");
            }
            return "redirect:/";
        }
        model.addAttribute("errorMsg", "이메일 또는 비밀번호가 올바르지 않습니다.");
        return "user/login";
    }

    // 주소 입력 페이지
    @GetMapping("/sns-join")
    public String snsJoin(HttpSession session, Model model) {
        UserVO userVO = (UserVO) session.getAttribute("snsJoinUser");
        if (userVO == null) {
            return "redirect:/user/login";
        }
        model.addAttribute("userVO", userVO);
        return "user/sns-join";
    }

    // 주소 입력 후 가입 처리
    @PostMapping("/sns-joinok")
    public String snsJoinok(@RequestParam String address,
                            @RequestParam(required = false) String address2,
                            @RequestParam(required = false) String passwordHash,
                            HttpSession session) {
        UserVO userVO = (UserVO) session.getAttribute("snsJoinUser");
        if (userVO == null) {
            return "redirect:/user/login";
        }

        // 주소 합치기
        String fullAddress = address;
        if (address2 != null && !address2.trim().isEmpty()) {
            fullAddress = address + " " + address2;
        }
        userVO.setAddress(fullAddress);

        // 등급 결정
        if (fullAddress.contains("서울")) {
            userVO.setGrade("regular");
        } else {
            userVO.setGrade("associate");
        }
        // 비밀번호 설정
        if (passwordHash != null && !passwordHash.trim().isEmpty()) {
            userVO.setPasswordHash(passwordEncoder.encode(passwordHash));
        }

        userService.getUserSnsJoinOK(userVO);

        // 임시 세션 제거 후 로그인 처리
        session.removeAttribute("snsJoinUser");
        session.setAttribute("logInChk", "ok");
        session.setAttribute("uvo", userVO);
        userService.updateLastLoginAt(userVO.getUserId());
        return "redirect:/";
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
        try {
            // 이메일 중복 체크 (is_deleted=0 기준)
            if (!userService.checkEmail(userVO.getEmail())) {
                model.addAttribute("errorMsg", "이미 사용 중인 이메일입니다.");
                return "user/join";
            }

            userVO.setPasswordHash(passwordEncoder.encode(userVO.getPasswordHash()));
            String address = userVO.getAddress();
            if (address != null && address.contains("서울")) {
                userVO.setGrade("regular");
            } else {
                userVO.setGrade("associate");
            }

            // 탈퇴 계정 여부 확인 후 재활성화 or 신규 가입
            UserVO deletedUser = userService.findDeletedByEmail(userVO.getEmail());
            if (deletedUser != null) {
                // 탈퇴 계정 재활성화
                userVO.setUserId(deletedUser.getUserId());
                userService.reactivateUser(userVO);
            } else {
                // 신규 가입
                userService.getUserJoinOK(userVO);
            }
            return "redirect:/user/login";

        } catch (Exception e) {
            log.error("회원가입 오류 : {}", e.getMessage());
            model.addAttribute("errorMsg", "회원가입 처리 중 오류가 발생했습니다.");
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

    @GetMapping("/find/id")
    public String findIdForm() {
        return "user/find-id";
    }

    @PostMapping("/find/id")
    public String findId(@RequestParam String name,
                         @RequestParam String phone,
                         Model model) {
        // 전화번호 하이픈 제거 후 조회
        String cleanPhone = phone.replaceAll("-", "");
        // DB에 하이픈 포함 저장된 경우를 위해 둘 다 시도
        UserVO user = userService.findByNameAndPhone(name, phone);
        if (user == null) {
            user = userService.findByNameAndPhone(name, cleanPhone);
        }

        if (user == null) {
            model.addAttribute("errorMsg", "일치하는 회원 정보를 찾을 수 없습니다.");
        } else {
            // 이메일 일부 마스킹
            model.addAttribute("userName", user.getName());
            model.addAttribute("userEmail", maskEmail(user.getEmail()));
        }
        model.addAttribute("name", name);
        model.addAttribute("phone", phone);
        return "user/find-id";
    }

    @GetMapping("/find/password")
    public String findPasswordForm() {
        return "user/find-password";
    }

    @PostMapping("/find/password")
    public String findPassword(@RequestParam String name,
                               @RequestParam String phone,
                               @RequestParam String email,
                               Model model,
                               HttpSession session) {
        try {
            userService.sendTempPassword(name, phone, email);
            // 임시 비밀번호 발급된 이메일 세션에 저장
            UserVO user = userService.findByNameAndPhone(name, phone);
            session.setAttribute("tempPwEmail", user.getEmail());
            model.addAttribute("successMsg", "임시 비밀번호가 이메일로 발송되었습니다.");
        } catch (Exception e) {
            model.addAttribute("errorMsg", e.getMessage());
        }
        model.addAttribute("name", name);
        model.addAttribute("phone", phone);
        model.addAttribute("email", email);
        return "user/find-password";
    }
    @GetMapping("/clear-temp-pw-flag")
    @ResponseBody
    public ResponseEntity<Void> clearTempPwFlag(HttpSession session) {
        session.removeAttribute("isTempPw");
        return ResponseEntity.ok().build();
    }

}
