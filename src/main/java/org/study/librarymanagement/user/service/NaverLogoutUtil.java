package org.study.librarymanagement.user.service;

import lombok.extern.slf4j.Slf4j;

import javax.net.ssl.HttpsURLConnection;
import java.io.OutputStreamWriter;
import java.net.URL;

@Slf4j
public class NaverLogoutUtil {
    private static final String CLIENT_ID = "1zd0XKJgbtNiUFcamvSt";
    private static final String CLIENT_SECRET = "TMK_87BxCf";
    private static final String NAVER_TOKEN_API = "https://nid.naver.com/oauth2.0/token";

    public static void logoutByAccessToken(String accessToken) {
        HttpsURLConnection connection = null;
        try {
            URL url = new URL(NAVER_TOKEN_API);
            connection = (HttpsURLConnection) url.openConnection();
            connection.setRequestMethod("POST");
            connection.setDoOutput(true);
            // 파라미터 설정
            String param = "grant_type=delete"
                    + "&client_id=" + CLIENT_ID
                    + "&client_secret=" + CLIENT_SECRET
                    + "&client_id_token=" + accessToken
                    + "&service_provider=NAVER";
            try(OutputStreamWriter writer = new OutputStreamWriter(connection.getOutputStream())) {
                writer.write(param);
                writer.flush();
            }
            int responseCode = connection.getResponseCode();
            if (responseCode == HttpsURLConnection.HTTP_OK) {
                log.info("Naver Logout success : {} ", responseCode);
            }else {
                log.info("Naver Logout Error : {} ", responseCode);
            }
        }catch (Exception e){
            log.info(e.getMessage());
        }finally {
            if (connection != null) connection.disconnect();
        }
    }
}
