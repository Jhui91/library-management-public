package org.study.librarymanagement.keyword.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.keyword.mapper.KeywordMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class KeywordService {

    private final KeywordMapper mapper;

    public void saveKeyword(String keyword) {
        mapper.upsert(keyword);
    }

    public List<String> getTopKeywords() {
        return mapper.findTop10();
    }
}