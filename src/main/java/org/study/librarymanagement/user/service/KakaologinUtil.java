package org.study.librarymanagement.user.service;

import com.google.gson.Gson;
import lombok.extern.slf4j.Slf4j;
import org.study.librarymanagement.user.vo.KakaoUserVO;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;

@Slf4j
public class KakaologinUtil {
    private static final String CLIENT_ID = "00d9a4ab97ebe62c42d6cfc7e8c78a4a";
    private static final String CLIENT_SECRET = "QBEDRB75IDDsYk5e0NzMLl63XWuWEBzv";
    //private static final String REDIRECT_URI = "http://localhost:8080/library-management/user/kakaologin";
    private static final String REDIRECT_URI = "http://140.245.68.229:8080/library-management/user/kakaologin";

    // 인가코드 보내서 Access Token받기
    public static String getAccessToken(String code) {
        try {
            String reqURL = "https://kauth.kakao.com/oauth/token";

            URL url = new URL(reqURL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            // 서버로 데이터를 보내겠다.(요청 본문에 데이터를 쓸수 있게 한다.(post)
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            // 요청을 보낼때 헤더를 설정
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=utf-8");
            // 필요 파라미터 설정
            String param = "grant_type=authorization_code"
                    +"&client_id="+CLIENT_ID
                    +"&redirect_uri="+REDIRECT_URI
                    +"&code="+code
                    +"&client_secret="+CLIENT_SECRET;
            // 보내기
            try(OutputStreamWriter writer = new OutputStreamWriter(conn.getOutputStream())) {
                writer.write(param);
                writer.flush();
            }

            // AccessToken 받기
            BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            StringBuffer sb = new StringBuffer();
            String msg;
            while ((msg = br.readLine()) != null) {
                sb.append(msg);
            }
            // 결과 보기 (String)
            //System.out.println(sb.toString());

            // JSON 방식으로 처리 하자
            // Gson 라이브러리 사용 (카카오/네이버 JSON 파싱) => pom.xml
            // JSON     -> java 객체  (fromJson())  현재사용
            // java객체  -> JSON      (toJson())
            Gson gson = new Gson();
            // AccessTokenResponse.class => access_token 파싱하는 내부클래스
            AccessTokenResponse tokenResponse = gson.fromJson(sb.toString(), AccessTokenResponse.class);
            return tokenResponse.getAccess_token();
        } catch (Exception e) {
            log.info("Access Token Error : {}", e.getMessage());
            return null;
        }
    }

    // 내부클래스 : access_token 파싱하는 내부클래스
    private static class AccessTokenResponse {
        private String access_token;
        public String getAccess_token() {return access_token;}
        public void setAccess_token(String access_token) {this.access_token = access_token;}
    }

    // accessToken을 가지고 사용자 정보 받기
    public static KakaoUserVO getUserInfo(String accessToken){
        try{
            String reqURL = "https://kapi.kakao.com/v2/user/me";

            URL url = new URL(reqURL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            // 서버로 데이터를 보내겠다.(요청 본문에 데이터를 쓸수 있게 한다.(post)
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            // 요청을 보낼때 헤더를 설정
            conn.setRequestProperty("Authorization", "Bearer " + accessToken);
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded;charset=utf-8");

            BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            StringBuffer sb = new StringBuffer();
            String msg;
            while ((msg = br.readLine()) != null) {
                sb.append(msg);
            }
            // 결과 보기 (String)
            //System.out.println(sb.toString());

            // JSON     -> java 객체  (fromJson())  현재사용
            Gson gson = new Gson();
            // 자동으로 vo 안에 값이 들어간다.
            // KakaoUserVO kakaoUserVO = gson.fromJson(sb.toString(), KakaoUserVO.class);
            // return kakaoUserVO;
            return gson.fromJson(sb.toString(), KakaoUserVO.class);
        }catch (Exception e){
            log.info("UserInfo Error : {}", e.getMessage());
            return null;
        }
    }
}
