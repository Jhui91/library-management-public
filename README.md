# 도서관 관리 시스템 (Library Management System)

Spring Boot 기반의 도서관 통합 관리 시스템으로, 도서 대출·예약·검색부터 AI 챗봇, SNS 로그인까지 지원하는 풀스택 웹 애플리케이션입니다.

---

## 기술 스택

| 분류 | 기술 |
|------|------|
| Backend | Java 21, Spring Boot 4.0.5, Spring Security |
| ORM | MyBatis 4.0.1 |
| Database | MySQL 8.0 |
| Frontend | JSP, JSTL, HTML/CSS/JavaScript |
| External API | Naver Book API, OpenAI GPT-4o-mini, Kakao OAuth, Naver OAuth, Kakao Map |
| Mail | Naver SMTP |
| Build | Maven |
| ETC | Apache POI (Excel), Lombok, OkHttp3, Jackson |

---

## 주요 기능

### 일반 사용자

- **회원가입 / 로그인** - 이메일 인증, 카카오·네이버 소셜 로그인(OAuth 2.0)
- **도서 검색** - 키워드 검색, 자동완성, 인기 검색어
- **대출 관리** - 대출 신청 / 연장(7일, 1회) / 반납 신청
- **예약** - 대출 중인 도서 예약 및 순번 확인
- **희망 도서 신청** - 미보유 도서 구입 요청
- **찜 목록** - 관심 도서 저장
- **부재 신고** - 연체 기간 중 부재 소명
- **마이페이지** - 대출·예약·신청·알림 통합 관리
- **AI 챗봇** - GPT-4o-mini 기반 자연어 응답, FAQ, 빠른 메뉴

### 관리자

- **대시보드** - 도서·대출·회원 현황 통계 및 차트
- **도서 관리** - 등록·수정·삭제, 네이버 API 자동 검색 연동, Excel 일괄 등록·내보내기
- **대출 관리** - 대출 승인·반려·반납 처리, 연체 현황
- **예약 관리** - 예약 현황 및 취소 처리
- **회원 관리** - 회원 조회·상세 확인·알림 발송
- **희망 도서 처리** - 신청 승인·반려, 구입 후 도서와 연결
- **부재 신고 처리** - 소명 승인·반려
- **공지·이벤트 관리** - 공지사항(상단 고정 지원), 이벤트 등록
- **홈 콘텐츠 관리** - 슬라이드 배너(최대 4개), 명언 관리
- **챗봇 관리** - FAQ·빠른 메뉴 설정, 미응답 질문 로그 확인
- **알림 발송** - 개별·일괄 알림, 연체·반납 예정 자동 알림(매일 오전 8시)

---

## 프로젝트 구조

```
src/main/
├── java/org/study/librarymanagement/
│   ├── admin/          # 관리자 기능
│   ├── book/           # 도서 조회·상세
│   ├── chatbot/        # AI 챗봇
│   ├── config/         # 보안·인터셉터·웹 설정
│   ├── event/          # 이벤트
│   ├── external/naver/ # 네이버 도서 API
│   ├── home/           # 홈·슬라이드·명언
│   ├── keyword/        # 검색 키워드 추적
│   ├── loan/           # 대출
│   ├── mypage/         # 마이페이지
│   ├── notice/         # 공지사항
│   ├── notification/   # 알림 스케줄러
│   ├── report/         # 부재 신고
│   ├── request/        # 희망 도서
│   ├── reservation/    # 예약
│   ├── search/         # 검색
│   ├── user/           # 회원가입·로그인·OAuth
│   └── wishlist/       # 찜 목록
├── resources/
│   ├── application.properties
│   └── mapper/         # MyBatis XML mapper (17개)
└── webapp/WEB-INF/views/
    ├── admin/          # 관리자 JSP
    ├── book/           # 도서 JSP
    ├── mypage/         # 마이페이지 JSP
    ├── user/           # 로그인·회원가입 JSP
    └── layout/         # 공통 레이아웃
```

---

## 시작하기

### 사전 요구사항

- Java 21
- Maven 3.8+
- MySQL 8.0

### 빌드 및 실행

```bash
# 저장소 클론
git clone <repository-url>
cd library-management

# 빌드
./mvnw clean package

# 실행
./mvnw spring-boot:run
```

실행 후 `http://localhost:8080/library-management` 에서 접속 가능합니다.

### 환경 설정

`src/main/resources/application.properties` 에서 아래 항목을 환경에 맞게 설정합니다.

```properties
# 데이터베이스
spring.datasource.url=jdbc:mysql://<HOST>:3306/<DB_NAME>
spring.datasource.username=<USERNAME>
spring.datasource.password=<PASSWORD>

# OpenAI
openai.api.key=<YOUR_OPENAI_API_KEY>

# 네이버 도서 API
naver.client.id=<CLIENT_ID>
naver.client.secret=<CLIENT_SECRET>

# 카카오 OAuth
kakao.client.id=<CLIENT_ID>

# 네이버 OAuth
naver.oauth.client.id=<CLIENT_ID>
naver.oauth.client.secret=<CLIENT_SECRET>

# 메일 (Naver SMTP)
spring.mail.username=<EMAIL>
spring.mail.password=<PASSWORD>
```

---

## 기능 흐름 (JSP 기준)

> `{알림}` = 해당 사용자에게 알림 발송  
> `(로그인 필요)` = 비로그인 시 로그인 페이지로 이동

---

### [사용자]

#### 회원가입 / 로그인

- **일반 가입**  
  헤더 > 회원가입 버튼 → `user/join.jsp` > 이메일 인증코드 발송 → 인증 확인 → 가입 완료 → `user/login.jsp`

- **SNS 가입 (카카오/네이버)**  
  `user/login.jsp` > 카카오 로그인 / 네이버 로그인 버튼 → OAuth 인증 → 신규 회원: `user/sns-join.jsp` > 추가 정보 입력 후 가입 완료 → `홈` / 기존 회원: 바로 로그인 → `홈`

- **아이디 찾기**  
  `user/login.jsp` > 아이디 찾기 → `user/find-id.jsp` > 이름 + 전화번호 입력 후 찾기 → 결과(마스킹 이메일) 표시

- **비밀번호 찾기**  
  `user/login.jsp` > 비밀번호 찾기 → `user/find-password.jsp` > 이름 + 전화번호 입력 후 찾기 → 임시 비밀번호 이메일 발송

---

#### 자료검색

- **도서 검색**  
  `book/home.jsp` > 자료검색 버튼 → `book/search.jsp` > 키워드 입력 후 검색 → `book/searchResults.jsp` > 도서 클릭 → `book/detail.jsp`

- **인기 검색어 검색**  
  `book/search.jsp` > 인기 검색어 클릭 → `book/searchResults.jsp`

---

#### 관심도서 (로그인 필요)

- **도서 상세에서 추가/취소**  
  `book/detail.jsp` > 관심도서 담기 버튼 → 관심도서 추가 (버튼 토글)  
  `book/detail.jsp` > 관심도서 취소 버튼 → 관심도서 취소 (버튼 토글)

- **마이페이지에서 관리**  
  `mypage/wishlist.jsp` > 도서 카드 X 버튼 → 개별 삭제  
  `mypage/wishlist.jsp` > 전체 삭제 버튼 → 전체 삭제  
  `mypage/wishlist.jsp` > 도서 카드 클릭 → `book/detail.jsp`

---

#### 대출 / 반납 (로그인 필요)

- **대출 신청**  
  `book/detail.jsp` > 대출 신청 버튼 → 승인 대기 중 상태  
  ※ 관리자 승인 후 → 대출 중 상태

- **반납**  
  `mypage/loans.jsp` > 반납 버튼 → 반납 완료

- **반납예정일 연장**  
  `mypage/loans.jsp` > 7일 연장 버튼 → 반납예정일 7일 연장 (1회 한정)

- **대출 불가 상태 (버튼 비활성)**
  - 승인 대기 중: 승인 대기 중 표시
  - 이미 대출 중 (본인): 대출 중 표시
  - 예약 대기 중 (본인): 예약 중 표시
  - 예약 준비 완료 (본인): 예약 도서 대출 가능 표시
  - 예약 마감 (3명): 예약 마감 표시
  - 비로그인: 로그인 후 대출 신청 → `user/login.jsp`

> **주의사항**
> - 대출 신청 시 동일 도서 타 회원 대출·예약 불가
> - 대출 승인 후 예약 가능 (최대 3명)
> - 정회원: 최대 5권 / 14일, 준회원: 최대 3권 / 7일

---

#### 예약 (로그인 필요)

- **예약 신청**  
  `book/detail.jsp` > 예약 신청 버튼 → 예약 대기 (순번 부여)

- **예약 도서 대출 신청**  
  대출 중 도서 반납 후 → `mypage/reservations.jsp` > 대출 신청 버튼 (순번 1번만 활성) → 대출 신청 등록 → 관리자 승인 후 대출 중

- **예약 취소**  
  `mypage/reservations.jsp` > 예약 취소 버튼 → 예약 취소

> **주의사항**
> - 예약 대기 순번 1번부터 대출 신청 가능

---

#### 희망도서 (로그인 필요)

- **신청**  
  `mypage/requests.jsp` > 도서 검색 (네이버 API) → 도서 선택 → 사유 입력 → 희망도서 신청 버튼 → 신청 완료 (하단 신청 내역에 추가)

- **신청 내역 확인**  
  `mypage/requests.jsp` > 신청 내역 목록 → 상태 확인 (검토중 → 승인됨 → 발주됨 → 구비완료 / 반려됨)

---

#### 서가부재 신고 (로그인 필요)

- **신고**  
  `book/detail.jsp` > 상황 입력 후 서가 부재 신고 버튼 → 신고 접수

- **신고 내역 확인**  
  `mypage/reports.jsp` > 신고 목록 → 상태 확인 (검토중 / 승인 / 반려)

---

#### 마이페이지

- **홈**  
  `mypage/index.jsp` — 대출 중 / 예약 중 / 관심도서 / 희망도서 신청 현황 카드 + 최근 대출 도서 목록

- **알림**  
  `mypage/notifications.jsp` > 개별 읽음 버튼 → 읽음 처리  
  `mypage/notifications.jsp` > 전체 읽음 버튼 → 전체 읽음 처리  
  헤더 알림 아이콘 → 미읽음 개수 표시 (실시간)

- **정보수정**  
  `mypage/profile.jsp` > 비밀번호 확인 → 확인 후 수정 폼 활성화 → 저장  
  `mypage/profile.jsp` > 회원탈퇴 버튼 → 확인 dialog → 탈퇴 처리 → `user/login.jsp`

---

#### 챗봇

- **대화**  
  푸터 FAB 버튼 → 챗봇 팝업 오픈 → 메시지 입력 후 전송 → GPT-4o-mini 응답

- **FAQ**  
  챗봇 팝업 > FAQ 항목 클릭 → 답변 표시

- **빠른 메뉴**  
  챗봇 팝업 > 빠른 메뉴 버튼 클릭 → 해당 키워드로 메시지 전송

- **새 대화**  
  챗봇 팝업 > 새 대화 버튼 → 대화 기록 초기화

---

#### 도서관 안내 / 소식

- **도서관 안내**  
  헤더 > 도서관 안내 > 인사말 / 연혁 / 이용시간 / 찾아오시는 길 → 각 안내 페이지 (정적 정보)

- **공지사항**  
  헤더 > 공지사항 → `notice/list.jsp` > 제목 클릭 → `notice/detail.jsp`

- **행사안내**  
  헤더 > 행사안내 → `event/list.jsp` > 행사 카드 클릭 → `event/detail.jsp`

---

### [관리자]

#### 대출 / 반납

- **대출 승인/거절**  
  `admin/loans.jsp` > 승인 버튼 `{알림}` → 대출 처리  
  `admin/loans.jsp` > 거절 버튼 `{알림}` → 대출 거절

- **직접 대출**  
  `admin/loans.jsp` > 직접 대출 버튼 → 관리자 직접 대출 처리

- **반납 처리**  
  `admin/loans.jsp` > 반납 처리 버튼 → 반납 완료

---

#### 희망도서

- **승인 → 구비 흐름**  
  `admin/requests.jsp` > 사유 입력 후 승인 버튼 `{알림}` → 주문 후 발주 버튼 `{알림}` → 배송완료 후 구비완료 버튼 `{알림}` → 도서 등록 `{알림}`

- **반려**  
  `admin/requests.jsp` > 사유 입력 후 반려 버튼 → 반려 처리

---

#### 서가부재 신고

- **처리**  
  `admin/reports.jsp` > 승인 버튼 → 신고 승인  
  `admin/reports.jsp` > 사유 입력 후 반려 버튼 → 신고 반려

---

#### 도서 관리

- **도서 등록**  
  `admin/books.jsp` > 도서 등록 버튼 → `admin/bookForm.jsp` > 네이버 도서 검색으로 정보 자동 입력 → 저장

- **도서 수정 / 삭제**  
  `admin/books.jsp` > 수정 버튼 → `admin/bookForm.jsp` > 수정 후 저장  
  `admin/books.jsp` > 삭제 버튼 → 소프트 삭제

- **Excel 일괄 등록 / 내보내기**  
  `admin/books.jsp` > Excel 업로드 → 일괄 등록  
  `admin/books.jsp` > Excel 다운로드 → 현재 도서 목록 내보내기

---

#### 회원 관리

- **회원 조회**  
  `admin/users.jsp` > 검색/필터 → 목록 갱신 → 회원 클릭 → 상세 모달

---

#### 공지 / 행사 관리

- **공지**  
  `admin/notices.jsp` > 공지 등록 → `admin/noticesForm.jsp` > 저장  
  `admin/notices.jsp` > 수정 / 삭제 / 상단 고정 토글

- **행사**  
  `admin/events.jsp` > 행사 등록 / 수정 / 삭제 (인라인 모달)

---

#### 홈 콘텐츠 관리

- **슬라이드 배너**  
  `admin/slides.jsp` > 등록 / 수정 / 삭제 (활성 슬라이드 최대 4개)

- **명언**  
  `admin/wise-sayings.jsp` > 등록 / 수정 / 삭제

---

#### 알림 발송

- **수동 발송**  
  `admin/notifications.jsp` > 대상 선택 후 알림 발송 → 발송 이력 `admin/notifications-log.jsp`

- **자동 발송** (매일 오전 8시)  
  반납 3일 전 알림 / 연체 발생 알림 → 자동 발송

---

#### 챗봇 관리

- **FAQ**  
  `admin/chatbot/faq.jsp` > 등록 / 수정 / 삭제

- **빠른 메뉴**  
  `admin/chatbot/quickmenu.jsp` > 등록 / 수정 / 삭제

- **미응답 질문 확인**  
  `admin/chatbot/unanswered.jsp` > 미응답 질문 로그 열람

- **통계**  
  `admin/chatbot/stats.jsp` > 챗봇 이용 통계 차트 열람

---

## 보안

- 비밀번호 BCrypt 암호화 (Spring Security)
- 세션 기반 인증, 로그인 인터셉터 (`/mypage/**`, `/admin/**`)
- 이메일 인증 회원가입
- OAuth 2.0 소셜 로그인

---

## 라이선스

본 프로젝트는 학습 목적으로 제작된 팀 프로젝트입니다.
