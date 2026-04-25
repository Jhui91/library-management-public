package org.study.librarymanagement.admin.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.home.mapper.SlideMapper;
import org.study.librarymanagement.home.mapper.WiseSayingMapper;
import org.study.librarymanagement.home.vo.SlideVO;
import org.study.librarymanagement.home.vo.WiseSayingVO;

import java.util.Map;

@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminContentController {

    private final SlideMapper slideMapper;
    private final WiseSayingMapper wiseSayingMapper;

    // 슬라이드
    @GetMapping("/slides")
    public String slidesPage(Model model) {
        model.addAttribute("slides", slideMapper.getAllSlides());
        return "admin/slides";
    }

    @PostMapping("/slides")
    @ResponseBody
    public ResponseEntity<?> addSlide(@RequestBody SlideVO slide) {
        if (slideMapper.countActiveSlides() >= 4 && slide.getIsActive() == 1) {
            return ResponseEntity.badRequest().body(Map.of("message", "슬라이드는 최대 4개까지 등록할 수 있습니다."));
        }
        slideMapper.insertSlide(slide);
        return ResponseEntity.ok(Map.of("slideId", slide.getSlideId()));
    }

    @PutMapping("/slides/{slideId}")
    @ResponseBody
    public ResponseEntity<?> updateSlide(@PathVariable int slideId, @RequestBody SlideVO slide) {
        slide.setSlideId(slideId);
        SlideVO existing = slideMapper.getSlideById(slideId);
        if (existing == null) {
            return ResponseEntity.notFound().build();
        }
        // 비활성→활성 전환 시 최대 4개 체크 (기존 슬라이드 제외)
        if (existing.getIsActive() == 0 && slide.getIsActive() == 1
                && slideMapper.countActiveSlides() >= 4) {
            return ResponseEntity.badRequest().body(Map.of("message", "슬라이드는 최대 4개까지 활성화할 수 있습니다."));
        }
        slideMapper.updateSlide(slide);
        return ResponseEntity.ok().build();
    }

    @DeleteMapping("/slides/{slideId}")
    @ResponseBody
    public ResponseEntity<?> deleteSlide(@PathVariable int slideId) {
        slideMapper.deleteSlide(slideId);
        return ResponseEntity.ok().build();
    }

    // 고전 문학 문구

    @GetMapping("/wise-sayings")
    public String wiseSayingsPage(Model model) {
        model.addAttribute("wiseSayings", wiseSayingMapper.getAllWiseSayings());
        return "admin/wise-sayings";
    }

    @PostMapping("/wise-sayings")
    @ResponseBody
    public ResponseEntity<?> addWiseSaying(@RequestBody WiseSayingVO vo) {
        wiseSayingMapper.insertWiseSaying(vo);
        return ResponseEntity.ok(Map.of("id", vo.getId()));
    }

    @PutMapping("/wise-sayings/{id}")
    @ResponseBody
    public ResponseEntity<?> updateWiseSaying(@PathVariable int id, @RequestBody WiseSayingVO vo) {
        vo.setId(id);
        wiseSayingMapper.updateWiseSaying(vo);
        return ResponseEntity.ok().build();
    }

    @DeleteMapping("/wise-sayings/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteWiseSaying(@PathVariable int id) {
        wiseSayingMapper.deleteWiseSaying(id);
        return ResponseEntity.ok().build();
    }
}
