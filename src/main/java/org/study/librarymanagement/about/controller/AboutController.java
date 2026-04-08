package org.study.librarymanagement.about.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Slf4j
@Controller
@RequestMapping("/about")
public class AboutController {
    @Value("${kakao.map.key}")
    private String kakaoMapKey;

    @GetMapping("/greeting")
    public String aboutGreeting(Model model) {
        model.addAttribute("greetingImageUrl", "https://www.nl.go.kr/resource/templete/nl/img/sub/1f01.jpg");
        return "about/greeting";
    }

    @GetMapping("/history")
    public String aboutHistory() {
        return "about/history";
    }

    @GetMapping("/hours")
    public String aboutHours() {
        return "about/hours";
    }

    @RequestMapping("/directions")
    public String kakaoMap(Model model) {
        model.addAttribute("kakaoMapKey", kakaoMapKey);
        return "about/directions";
    }
}
