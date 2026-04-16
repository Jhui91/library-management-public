package org.study.librarymanagement.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Value("${file.upload.path}")
    private String uploadPath;

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        String fullPath = System.getProperty("user.dir")
                .replace("\\", "/") + "/" + uploadPath;

        registry.addResourceHandler("/upload/**")
                .addResourceLocations("file:" + fullPath);
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {

        // 로그인 필요 페이지
        registry.addInterceptor(new LoginInterceptor())
                .addPathPatterns(
                        "/mypage/**",          // 마이페이지 전체
                        "/api/chatbot/**"      // 챗봇 API (로그인 사용자만 이력 저장)
                )
                .excludePathPatterns(
                        "/api/chatbot/faq",    // FAQ는 비로그인도 조회 가능
                        "/api/chatbot/quickmenu"
                );

        // ── 관리자 전용 페이지 ──────────────────────────────
        registry.addInterceptor(new AdminInterceptor())
                .addPathPatterns(
                        "/admin/**"            // 관리자 페이지 전체
                );
    }
}
