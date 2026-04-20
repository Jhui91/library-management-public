package org.study.librarymanagement.wishlist.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.wishlist.entity.WishBook;

import java.util.List;

@Mapper
public interface WishBookMapper {

    int existsWish(@Param("userId") Long userId, @Param("bookId") Long bookId);

    void insertWish(@Param("userId") Long userId, @Param("bookId") Long bookId);

    int deleteWish(@Param("userId") Long userId, @Param("bookId") Long bookId);

    List<WishBook> findMyWishlist(@Param("userId") Long userId);

    int deleteAllByUserId(@Param("userId") Long userId);


}