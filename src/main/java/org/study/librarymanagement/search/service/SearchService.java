package org.study.librarymanagement.search.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.external.naver.NaverBookService;
import org.study.librarymanagement.keyword.service.KeywordService;
import org.study.librarymanagement.search.dto.SearchRequest;
import org.study.librarymanagement.search.mapper.SearchMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class SearchService {

    private final SearchMapper searchMapper;
    private final KeywordService keywordService;
    private final BookMapper bookMapper;
    private final NaverBookService naverBookService;

    // 인기 검색어
    public List<String> getPopularKeywords() {
        return keywordService.getTopKeywords();
    }

    // 자동완성
    public List<Book> suggest(String keyword) {
        return bookMapper.searchTop5(keyword);
    }

    // 🔥 검색 핵심 로직
    public List<Book> search(SearchRequest req) {

        String keyword = req.getQ();

        // 1️⃣ DB에서 먼저 검색
        List<Book> result = searchMapper.search(req);

        // 2️⃣ 결과 없으면 네이버 API 호출
        if ((result == null || result.isEmpty())
                && keyword != null && !keyword.trim().isEmpty()) {

            List<Book> naverBooks = naverBookService.fetchBooks(keyword);

            // 3️⃣ DB 저장 (중복 방지)
            for (Book book : naverBooks) {

                if (book.getIsbn() == null || book.getIsbn().isEmpty()) {
                    continue; // ISBN 없으면 스킵
                }

                Book exist = bookMapper.findByIsbn(book.getIsbn());

                if (exist == null) {
                    bookMapper.insert(book);
                }
            }

            // 4️⃣ 다시 DB 검색
            result = searchMapper.search(req);
        }

        // 5️⃣ 인기 검색어 저장
        if (keyword != null && !keyword.trim().isEmpty()) {
            keywordService.saveKeyword(keyword);
        }

        return result;
    }
}