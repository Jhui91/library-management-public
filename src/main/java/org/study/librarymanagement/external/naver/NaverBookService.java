package org.study.librarymanagement.external.naver;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.external.naver.dto.NaverBookDto;

import java.util.ArrayList;
import java.util.List;

@Service
public class NaverBookService {

    public List<Book> fetchBooks(String query) {

        try {
            String url = "https://openapi.naver.com/v1/search/book.json?query=" + query;

            HttpHeaders headers = new HttpHeaders();
            headers.set("X-Naver-Client-Id", "YOUR_ID");
            headers.set("X-Naver-Client-Secret", "YOUR_SECRET");

            HttpEntity<String> entity = new HttpEntity<>(headers);
            RestTemplate rt = new RestTemplate();

            ResponseEntity<String> response =
                    rt.exchange(url, HttpMethod.GET, entity, String.class);

            // ✅ 직접 생성
            ObjectMapper objectMapper = new ObjectMapper();

            NaverBookDto dto =
                    objectMapper.readValue(response.getBody(), NaverBookDto.class);

            List<Book> result = new ArrayList<>();

            for (NaverBookDto.Item item : dto.getItems()) {
                Book b = new Book();
                b.setTitle(item.getTitle().replaceAll("<.*?>", ""));
                b.setAuthor(item.getAuthor());
                b.setPublisher(item.getPublisher());
                b.setIsbn(item.getIsbn());
                b.setPubdate(item.getPubdate() != null ? Integer.parseInt(item.getPubdate()) : null);
                b.setDescription(item.getDescription());
                b.setImage(item.getImage());
                b.setMaterialType("book");

                result.add(b);
            }

            return result;

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}