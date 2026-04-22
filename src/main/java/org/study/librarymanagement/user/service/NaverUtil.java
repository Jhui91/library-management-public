package org.study.librarymanagement.user.service;

import com.google.gson.Gson;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import org.study.librarymanagement.user.vo.NaverUserVO;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;

@Slf4j
public class NaverUtil {
    private static final String CLIENT_ID = "1zd0XKJgbtNiUFcamvSt";
    private static final String CLIENT_SECRET = "TMK_87BxCf";

    // 인가코드 AccessToken 에 받기
    public static String getAccessToken(String code,String state){
        try {
            String reqURL = "https://nid.naver.com/oauth2.0/token";

            URL url = new URL(reqURL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            // 서버로 데이터를 보내겠다.(요청 본문에 데이터를 쓸수 있게 한다.(post)
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            // 필요 파라미터
            String param = "grant_type=authorization_code"
                    +"&client_id="+CLIENT_ID
                    +"&client_secret="+CLIENT_SECRET
                    +"&code="+code
                    +"&state="+state;
            // 보내기
            try (OutputStreamWriter writer = new OutputStreamWriter(conn.getOutputStream())) {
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
            Gson gson = new Gson();
            AccessTokenResponse tokenResponse = gson.fromJson(sb.toString(),AccessTokenResponse.class);
            return tokenResponse.getAccess_token();

        }catch (Exception e){
            log.info("naver access token error : {} ", e.getMessage());
            return null;
        }
    }
    @Getter
    @Setter
    public static class AccessTokenResponse {
        private String access_token;
    }
    // accessToken을 받아서 사용자 정보 가져오기
    public static NaverUserVO getUserInfo(String accessToken){
        try{
            String reqURL = "https://openapi.naver.com/v1/nid/me";

            URL url = new URL(reqURL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            // 서버로 데이터 보내기 (요청 본문에 데이터 쓸수있게(post))
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            // 요청 보낼때 헤더 설정
            conn.setRequestProperty("Authorization", "Bearer "+accessToken);

            // AccessToken 받기
            BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            StringBuffer sb = new StringBuffer();
            String msg;
            while ((msg = br.readLine()) != null) {
                sb.append(msg);
            }
            // JSON -> java객체 (fromJson())
            Gson gson = new Gson();
            return gson.fromJson(sb.toString(),NaverUserVO.class);
        }catch (Exception e){
            log.info("naver access token error : {} ", e.getMessage());
            return null;
        }
    }
}
