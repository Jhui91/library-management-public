package org.study.librarymanagement.search.sercice;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.keyword.service.KeywordService;
import org.study.librarymanagement.search.dto.SearchRequest;
import org.study.librarymanagement.search.mapper.SearchMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class SearchService {

    private final SearchMapper searchMapper;
    private final KeywordService keywordService;

    public List<Book> search(SearchRequest req) {

        // 인기 검색어 저장
        if (req.getQ() != null && !req.getQ().isEmpty()) {
            keywordService.saveKeyword(req.getQ());
        }

        return searchMapper.search(req);
    }

    public List<String> getPopularKeywords() {
        return keywordService.getTopKeywords();
    }
}