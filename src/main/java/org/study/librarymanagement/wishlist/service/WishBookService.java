package org.study.librarymanagement.wishlist.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.wishlist.entity.WishBook;
import org.study.librarymanagement.wishlist.mapper.WishBookMapper;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class WishBookService {

    private final WishBookMapper wishBookMapper;

    public boolean toggleWish(Long userId, Long bookId) {
        int exists = wishBookMapper.existsWish(userId, bookId);

        if (exists > 0) {
            wishBookMapper.deleteWish(userId, bookId);
            return false;
        } else {
            wishBookMapper.insertWish(userId, bookId);
            return true;
        }
    }

    public void removeWish(Long userId, Long bookId) {
        wishBookMapper.deleteWish(userId, bookId);
    }

    public List<WishBook> getMyWishlist(Long userId) {
        return wishBookMapper.findMyWishlist(userId);
    }

    public void clearWishlist(Long userId) {
        wishBookMapper.deleteAllByUserId(userId);
    }

    public boolean isInWishlist(Long userId, Long bookId) {
        return wishBookMapper.existsWish(userId, bookId) > 0;
    }
}