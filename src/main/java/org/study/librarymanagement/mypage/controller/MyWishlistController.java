package org.study.librarymanagement.mypage.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.wishlist.service.WishBookService;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/wishlist")
public class MyWishlistController {

    private final WishBookService wishBookService;

    @GetMapping
    public String wishlist(Model model) {
        Long userId = 1L; // 임시
        model.addAttribute("wishList", wishBookService.getMyWishlist(userId));
        return "mypage/wishlist";
    }

    @PostMapping("/{bookId}")
    @ResponseBody
    public Map<String, Object> addOrToggleWish(@PathVariable Long bookId) {
        Long userId = 1L; // 임시
        boolean added = wishBookService.toggleWish(userId, bookId);
        return Map.of(
                "success", true,
                "added", added,
                "message", added ? "관심도서에 추가했습니다." : "관심도서에서 제거했습니다."
        );
    }

    @DeleteMapping("/{bookId}")
    @ResponseBody
    public Map<String, String> deleteWish(@PathVariable Long bookId) {
        Long userId = 1L; // 임시
        wishBookService.removeWish(userId, bookId);
        return Map.of("message", "관심도서를 삭제했습니다.");
    }

    @DeleteMapping
    @ResponseBody
    public Map<String, String> deleteAllWish() {
        Long userId = 1L; // 임시
        wishBookService.clearWishlist(userId);
        return Map.of("message", "관심도서를 전체 삭제했습니다.");
    }
}