package org.study.librarymanagement.chatbot.service;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import okhttp3.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

@Service
public class ChatGPTService {
    @Value("${openai.api.key}")
    private String RAWAPIKEY;

    @Value("${openai.model}")
    private String RAWMODEL;

    private static final String API_URL = "https://api.openai.com/v1/chat/completions";

    /*
        OpenAI API 호출
        @param messages role + content 맵 리스트 (system / user / assistant)
        @return GPT 답변 문자열
    */
    public String chat(List<Map<String, String>> messages) throws Exception {

        // 1. 입력값 검증
        if (RAWAPIKEY == null || !RAWAPIKEY.startsWith("sk-")) {
            throw new IllegalStateException("유효한 API 키가 없습니다.");
        }
        if (RAWMODEL == null || RAWMODEL.isBlank()) {
            throw new IllegalStateException("유효한 모델명이 없습니다.");
        }
        if (messages == null || messages.isEmpty()) {
            throw new IllegalStateException("messages가 비어있습니다.");
        }

        // 2. OkHttpClient 빌드
        OkHttpClient client = new OkHttpClient.Builder()
                .callTimeout(2,   TimeUnit.MINUTES)
                .readTimeout(2,   TimeUnit.MINUTES)
                .writeTimeout(2,  TimeUnit.MINUTES)
                .connectTimeout(15, TimeUnit.SECONDS)
                .retryOnConnectionFailure(true)
                .build();

        // 3. JSON 요청 바디 구성
        // { "model": "...", "messages": [ {"role":"...", "content":"..."}, ... ] }
        JsonObject jsonObject = new JsonObject();
        jsonObject.addProperty("model", RAWMODEL);

        JsonArray jsonArray = new JsonArray();
        for (Map<String, String> msg : messages) {
            if (!msg.containsKey("role") || !msg.containsKey("content")) {
                throw new IllegalStateException("messages 항목에 role 또는 content가 없습니다.");
            }
            JsonObject item = new JsonObject();
            item.addProperty("role",    msg.get("role"));
            item.addProperty("content", msg.get("content"));
            jsonArray.add(item);
        }
        jsonObject.add("messages", jsonArray);

        // 4. POST 요청 생성
        RequestBody body = RequestBody.create(
                jsonObject.toString(),
                MediaType.parse("application/json")
        );
        Request request = new Request.Builder()
                .url(API_URL)
                .header("Authorization", "Bearer " + RAWAPIKEY)
                .post(body)
                .build();

        // 5. API 호출 및 응답 파싱
        try (Response response = client.newCall(request).execute()) {
            String resBody = response.body().string();
            if (!response.isSuccessful()) {
                throw new RuntimeException("OpenAI API 오류: " + response.code() + " | " + resBody);
            }
            // { "choices": [ { "message": { "content": "답변" } } ] }
            JsonObject root = JsonParser.parseString(resBody).getAsJsonObject();
            return root.getAsJsonArray("choices")
                    .get(0).getAsJsonObject()
                    .getAsJsonObject("message")
                    .get("content").getAsString();
        }
    }
}
