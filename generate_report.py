import os
import html
from datetime import datetime

# Define files to include with their relative path and descriptive explanation
source_files = [
    {
        "path": "src/main/webapp/WEB-INF/web.xml",
        "description": "웹 애플리케이션의 서블릿 매핑 및 기본 인코딩 설정을 지정하는 배치 기술서(Deployment Descriptor)입니다."
    },
    {
        "path": "src/main/java/com/filter/CharacterEncodingFilter.java",
        "description": "모든 클라이언트 요청과 서버 응답에 대해 UTF-8 캐릭터셋을 강제하여 한글 및 강아지 이모지가 깨지지 않도록 방지하는 서블릿 필터 클래스입니다."
    },
    {
        "path": "src/main/java/dto/Snack.java",
        "description": "상품 정보를 정의하는 DTO(Data Transfer Object) 클래스입니다. 성분, 알레르기 경고, 중량, 재고 상태 등 반려견 수제 간식 쇼핑몰에 맞춘 모델 속성을 관리합니다."
    },
    {
        "path": "src/main/java/dto/Order.java",
        "description": "주문 정보를 저장하는 DTO 클래스로, 고객명 및 결제 수단과 더불어 반려견의 알레르기 유의사항 등 맞춤형 속성을 보관합니다."
    },
    {
        "path": "src/main/java/dto/Review.java",
        "description": "고객 솔직 후기 정보를 저장하는 DTO 클래스입니다. 별점, 견종, 반려견의 나이와 무게, 고민 정보 및 해시태그 목록을 저장합니다."
    },
    {
        "path": "src/main/java/dao/SnackRepository.java",
        "description": "수제 간식 목록 데이터를 관리하는 인메모리 레포지토리 클래스입니다. 싱글톤 패턴을 사용하여 전체 애플리케이션에서 일관된 상품 목록을 유지하고 신규 등록/삭제 등을 지원합니다."
    },
    {
        "path": "src/main/java/dao/OrderRepository.java",
        "description": "실시간 주문 내역을 인메모리 상에서 유지 관리하는 싱글톤 레포지토리 클래스입니다. 시뮬레이션용 초기 주문 데이터를 생성하고 상태 관리를 처리합니다."
    },
    {
        "path": "src/main/java/dao/ReviewRepository.java",
        "description": "다양한 품종과 크기별 반려견 먹방 더미 데이터를 50개 이상 생성하고 저장하여 다차원 후기 필터링에 제공하는 레포지토리 클래스입니다."
    },
    {
        "path": "src/main/java/util/ImageUtil.java",
        "description": "상품 목록 및 상세, 장바구니 등에서 로컬 간식 이미지 파일이 없을 경우 최적의 Unsplash 고화질 반려견/간식 이미지 풀을 세션당 난수로 셔플링하여 화면 일관성을 지키는 이미지 유틸리티 클래스입니다."
    },
    {
        "path": "src/main/java/controller/AddSnackServlet.java",
        "description": "관리자의 신규 간식 등록 요청을 처리하는 서블릿으로, MultipartConfig를 통해 이미지 파일을 업로드하고 Snack DTO를 생성하여 레포지토리에 반영합니다."
    },
    {
        "path": "src/main/java/controller/GetSnackServlet.java",
        "description": "특정 상품 ID(snackId)를 받아 해당 간식의 상세 정보 객체를 외부 라이브러리 없이 순수 문자열 포맷팅을 통해 JSON 데이터로 반환하는 API 서블릿입니다."
    },
    {
        "path": "src/main/java/controller/UpdateSnackServlet.java",
        "description": "관리자 대시보드 수정 모달에서 제출된 수정된 간식 정보 JSON 데이터를 수신하고 정규식 파서로 각 필드를 안전하게 파싱하여 인메모리 상태를 비동기로 갱신하는 서블릿입니다."
    },
    {
        "path": "src/main/webapp/layouts/header.jsp",
        "description": "모든 페이지에 공통으로 인클루드되는 헤더 프래그먼트입니다. Tailwind CSS CDN 연동, Google Web Font 주입 및 PetSnack의 커스텀 HSL 감성 컬러 팔레트를 선언합니다."
    },
    {
        "path": "src/main/webapp/layouts/menu.jsp",
        "description": "공통 레이아웃 네비게이션 바로, 로그인된 세션 상태에 따라 관리자 대시보드와 고객 몰 사이를 원클릭으로 전환할 수 있는 시뮬레이션 권한 스위치를 내장하고 있습니다."
    },
    {
        "path": "src/main/webapp/layouts/footer.jsp",
        "description": "모든 화면 최하단에 노출되는 공통 푸터로 브랜드 서명과 저작권 정보를 표시합니다."
    },
    {
        "path": "src/main/webapp/client/welcome.jsp",
        "description": "구매자 쇼핑몰의 메인 웰컴 페이지입니다. 편안한 감성의 비주얼 섹션과 브랜드 철학 약속 카드, 최근 매출 통계 연계 실시간 매장 대시보드를 출력합니다."
    },
    {
        "path": "src/main/webapp/client/snacks.jsp",
        "description": "구매자가 수제 간식을 탐색할 수 있는 카탈로그 페이지입니다. 카테고리별 실시간 필터 및 검색어 조회 기능을 연동했습니다."
    },
    {
        "path": "src/main/webapp/client/snack.jsp",
        "description": "간식의 상세 정보(원재료, 중량, 알레르기 안내문)를 보여주고 장바구니 담기 수량을 지정할 수 있는 상세 페이지입니다."
    },
    {
        "path": "src/main/webapp/client/addCart.jsp",
        "description": "상세 페이지에서 장바구니에 담기 요청이 올 때 세션 내 카트 객체를 갱신하여 수량을 안전하게 누적하는 비즈니스 로직 JSP입니다."
    },
    {
        "path": "src/main/webapp/client/cart.jsp",
        "description": "구매자가 담은 장바구니 목록을 꼼꼼하게 요약하여 출력하고 수량 변경, 개별/전체 삭제 및 모의 결제 주문 처리를 연동하는 장바구니 화면 페이지입니다."
    },
    {
        "path": "src/main/webapp/client/removeCart.jsp",
        "description": "장바구니 화면에서 수량을 차감하거나 품목을 제거할 때 호출되는 로직 페이지입니다."
    },
    {
        "path": "src/main/webapp/client/deleteCart.jsp",
        "description": "장바구니의 모든 내역을 비우고 페이지를 리디렉션하는 로직 페이지입니다."
    },
    {
        "path": "src/main/webapp/client/brandStory.jsp",
        "description": "브랜드 철학을 소개하는 페이지로 Intersection Observer API를 활용하여 화면 스크롤 시 부드럽게 시간차로 등장하는 애니메이션 효과를 보여줍니다."
    },
    {
        "path": "src/main/webapp/client/reviews.jsp",
        "description": "소중한 반려동물의 생생한 먹방 리뷰 피드 페이지입니다. 주요 고민별(입맛, 눈물 등) 및 크기별 멀티 필터 컨트롤을 통해 클라이언트 사이드에서 동적으로 카드를 보이거나 숨깁니다."
    },
    {
        "path": "src/main/webapp/client/magazine.jsp",
        "description": "사료 거부 견종을 위한 케어 정보 칼럼과 추천 수제 간식을 본문 내에 CTA 카드로 연동하여 자연스럽게 구매로 연결하는 기술적 SEO 기반 매거진 페이지입니다."
    },
    {
        "path": "src/main/webapp/admin/login.jsp",
        "description": "관리자 콘솔로 접속하기 위한 로그온 화면으로, 보안 상태 유지를 위해 깔끔한 검증 양식을 갖추고 있습니다."
    },
    {
        "path": "src/main/webapp/admin/processLogin.jsp",
        "description": "입력받은 관리자 계정 정보를 체크하여 세션 권한을 ADMIN으로 인가하고 대시보드로 이동시키는 로직 페이지입니다."
    },
    {
        "path": "src/main/webapp/admin/logout.jsp",
        "description": "관리자 세션을 안전하게 초기화하고 로그아웃 처리하는 페이지입니다."
    },
    {
        "path": "src/main/webapp/admin/dashboard.jsp",
        "description": "종합 관리자 대시보드 페이지입니다. 오늘의 매출, 신규주문, 품절 임박 경고 통계를 노출하고 상품 목록에서 특정 상품의 상세 정보를 비동기로 조회/수정할 수 있는 상세수정 모달 폼과 이벤트 스크립트를 완벽히 포함합니다."
    },
    {
        "path": "src/main/webapp/admin/addSnack.jsp",
        "description": "관리자가 신규 간식 상품을 폼 양식을 통해 원격 서블릿 엔드포인트로 업로드할 수 있는 등록 페이지입니다."
    },
    {
        "path": "src/main/webapp/admin/manageOrders.jsp",
        "description": "전체 접수된 고객의 주문 관리 대장입니다. 반려견 알레르기 위험도를 감지해 붉은 경고 배지를 동적으로 렌더링하고, 배송 상태 셀렉트 박스 조작 시 실시간 갱신을 지원합니다."
    },
    {
        "path": "src/main/webapp/admin/deleteSnack.jsp",
        "description": "인벤토리 목록에서 삭제 명령이 요청되었을 때 데이터를 소거하고 대시보드로 복귀시키는 처리 페이지입니다."
    }
]

# Set base project directory
base_dir = "C:/JAVA_Project/PetSnack"

# Self-Evaluation text (AI-assisted development)
self_evaluation = """
<h3>1. AI 협업 코드 구현 과정에 대한 스스로의 평가 (객관적 평가)</h3>
<p style="line-height: 1.6; text-align: justify;">
본 프로젝트는 기존의 도서 쇼핑몰 뼈대를 기반으로 반려동물 전문 프리미엄 수제 간식 D2C 커머스 플랫폼인 <b>'PetSnack'</b>으로 전환하고 고도화하는 과정을 인공지능(AI) 어시스턴트와의 협업을 통해 설계하고 완료하였습니다. 구현 과정 전반에 대한 객관적인 평가는 다음과 같습니다.
</p>
<ul style="line-height: 1.6; margin-left: 20px;">
    <li><b>생산성 및 속도의 비약적 향상:</b> 기존 JSP 코드베이스의 비효율적인 분기와 어지러운 Bootstrap UI 레이아웃을 최신 트렌드의 Tailwind CSS와 Vanilla JS 조합으로 마이그레이션하는 복잡한 작업을 AI 코드 리팩토링 기능의 도움을 받아 수 시간 내에 완수할 수 있었습니다. 특히 50여 개의 리얼한 반려견 스펙 및 고민 맞춤형 피드백 더미 데이터를 자바 모델 클래스 형태로 다량 확보하는 과정에서 데이터 엔지니어링 성능이 극대화되었습니다.</li>
    <li><b>아키텍처 설계와 비동기 연동의 완성도:</b> 특정 상품의 상세 정보를 서버(GET API 서블릿)에서 가져와 모달 레이어 팝업에 바인딩하고, 수정한 내용을 비동기 fetch 통신을 통해 JSON 페이로드로 전송하여 업데이트하는 핵심 파이프라인을 구축했습니다. 이 과정에서 외부 JSON 파서 라이브러리(GSON, Jackson 등)를 추가로 도입하지 않고 자바 서블릿 내에 정규 표현식 기반의 경량 JSON 파서를 설계하여, 외부 모듈 종속성 없이 순수 컴파일 안정성을 보장하도록 지능적인 코드를 작성했습니다.</li>
    <li><b>완전한 한글 깨짐 예방 및 기술적 완성도:</b> Tomcat WAS 환경에서 한국어 인코딩 설정 유실로 발생할 수 있는 깨짐(Mojibake) 문제를 해결하기 위해, 모든 JSP 상단 선언 및 UTF-8 캐릭터 인코딩 필터의 전역 매핑 작업을 꼼꼼하게 점검 및 반영하여 빌드 실패가 전혀 없는 견고한 코드베이스를 도출했습니다.</li>
</ul>

<h3>2. 소감 및 배운 점</h3>
<p style="line-height: 1.6; text-align: justify;">
이번 실습 프로젝트를 진행하며 기존 레거시 시스템을 신규 요구사항에 맞추어 도메인 전환(Domain Migration)하는 실무 수준의 설계를 경험해 볼 수 있었습니다. 처음에는 다수의 JSP 파일과 자바 클래스 간의 의존성 때문에 코드 수정 중 Mojibake(인코딩 에러)나 파일 미존재 예외 같은 까다로운 빌드 문제들이 빈번하게 마주할 것으로 예상되어 걱정이 앞섰습니다.<br><br>
그러나 AI 어시스턴트와의 유기적인 페어 프로그래밍을 통해, 전체적인 아키텍처 다이어그램을 설계하고 수정이 필요한 부분을 컴포넌트 단위로 세분화해 하나씩 해결해 나가는 방식을 터득하게 되었습니다. 단순 코딩 작업을 넘어, <b>"기획과 요구사항을 기술적 사양서로 치환하여 AI와 명확하게 커뮤니케이션하는 능력"</b>이 현대 개발자에게 얼마나 중요한 핵심 기술인지 몸소 배울 수 있었습니다.<br><br>
특히, SEO(검색엔진최적화)를 위한 콘텐츠 매거진 페이지를 기획하고, 이커머스에서 가장 중요한 구매 전환율(CRO)을 끌어올릴 수 있는 고민 필터링 리뷰 시스템 및 관리자 비동기 모달 수정을 직접 코딩해 보며 현업 풀스택 개발자의 워크플로우를 진정성 있게 맛보는 뜻깊은 계기가 되었습니다.
</p>
"""

# HTML template for generating .doc (which Word opens perfectly)
html_template = """<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>PetSnack 프로젝트 소스 코드 및 개발 완료 보고서</title>
    <style>
        body {{
            font-family: "Malgun Gothic", "맑은 고딕", Arial, sans-serif;
            font-size: 10pt;
            color: #2D2D2A;
            line-height: 1.5;
            margin: 20px;
        }}
        .cover-page {{
            text-align: center;
            padding-top: 100px;
            padding-bottom: 100px;
            height: 100%;
        }}
        .cover-title {{
            font-size: 24pt;
            font-weight: bold;
            color: #FF8A50;
            margin-bottom: 20px;
            line-height: 1.3;
        }}
        .cover-subtitle {{
            font-size: 14pt;
            color: #606060;
            margin-bottom: 150px;
        }}
        .cover-info {{
            font-size: 12pt;
            margin: 10px auto;
            width: 300px;
            text-align: left;
            border-top: 2px solid #FF8A50;
            padding-top: 20px;
            line-height: 2.0;
        }}
        .page-break {{
            page-break-before: always;
        }}
        h1 {{
            font-size: 18pt;
            color: #FF8A50;
            border-bottom: 2px solid #FF8A50;
            padding-bottom: 8px;
            margin-top: 40px;
        }}
        h2 {{
            font-size: 12pt;
            color: #2D2D2A;
            background-color: #F4EFE6;
            padding: 8px 12px;
            border-left: 5px solid #FF8A50;
            margin-top: 30px;
        }}
        h3 {{
            font-size: 11pt;
            color: #E06B33;
            margin-top: 25px;
        }}
        .toc-list {{
            list-style: none;
            padding-left: 0;
            line-height: 1.8;
        }}
        .toc-item {{
            margin-bottom: 8px;
            display: flex;
            justify-content: space-between;
        }}
        .file-section {{
            margin-bottom: 40px;
        }}
        .file-path {{
            font-family: "Courier New", monospace;
            font-size: 10pt;
            font-weight: bold;
            color: #8FAF9F;
            margin-bottom: 4px;
        }}
        .description {{
            font-size: 9.5pt;
            color: #555555;
            background-color: #FAFAF6;
            border: 1px solid #F4EFE6;
            padding: 10px 15px;
            border-radius: 8px;
            margin-bottom: 12px;
        }}
        .code-block {{
            font-family: "Courier New", Courier, monospace;
            font-size: 8.5pt;
            background-color: #F9F9FB;
            border: 1px solid #E4E4EB;
            padding: 15px;
            white-space: pre-wrap;
            word-wrap: break-word;
            line-height: 1.3;
            color: #333333;
        }}
    </style>
</head>
<body>

    <!-- [표지] Cover Page -->
    <div class="cover-page">
        <div style="height: 100px;"></div>
        <div class="cover-title">
            반려견 프리미엄 수제 간식 D2C 플랫폼 'PetSnack'<br>
            웹 애플리케이션 개발 완료 보고서
        </div>
        <div class="cover-subtitle">인터넷 프로그래밍 및 웹 개발 실습 최종 결과물</div>
        <div style="height: 150px;"></div>
        <div class="cover-info">
            <strong>과목 이름:</strong> 인터넷 프로그래밍 실습<br>
            <strong>학 번:</strong> [ 학번을 입력하세요 ]<br>
            <strong>이 름:</strong> [ 이름을 입력하세요 ]<br>
            <strong>제출 일자:</strong> 2026년 6월 23일<br>
        </div>
    </div>

    <div class="page-break"></div>

    <!-- [목차] Table of Contents -->
    <h1>목차 (Table of Contents)</h1>
    <ul class="toc-list">
        <li><b>1. 프로젝트 개요</b></li>
        <li><b>2. 배치 및 공통 필터 소스 코드</b></li>
        {toc_config_filter}
        <li><b>3. 백엔드 DTO 소스 코드</b></li>
        {toc_dto}
        <li><b>4. 백엔드 DAO (레포지토리) 소스 코드</b></li>
        {toc_dao}
        <li><b>5. 백엔드 유틸리티 및 컨트롤러 서블릿 소스 코드</b></li>
        {toc_controller}
        <li><b>6. 공통 레이아웃 컴포넌트 소스 코드</b></li>
        {toc_layouts}
        <li><b>7. 쇼핑몰 구매자(Client) 페이지 소스 코드</b></li>
        {toc_client}
        <li><b>8. 백오피스 관리자(Admin) 페이지 소스 코드</b></li>
        {toc_admin}
        <li><b>9. AI 협업 프로젝트 자체 평가 및 소감</b></li>
    </ul>

    <div class="page-break"></div>

    <!-- 1. 개요 -->
    <h1>1. 프로젝트 개요</h1>
    <p style="line-height: 1.6; text-align: justify;">
        본 프로젝트는 기존 도서 시장 쇼핑몰(BookMarket) 구조를 대폭 확장하고 완전히 리브랜딩하여, 반려견 수제 간식 전문 브랜드 <b>'PetSnack'</b>의 D2C 쇼핑몰 및 주문/재고 처리 백오피스를 설계 및 구현한 시스템입니다.<br><br>
        <b>핵심 구현 사항:</b><br>
        1. <b>브랜딩 테마 이식:</b> 기존 어둡고 정형화된 Bootstrap 뼈대를 버리고, Cozy Beige 및 Soft Ivory 색상을 기반으로 한 세련된 Tailwind CSS 모던 레이아웃 및 폰트 디자인 이식.<br>
        2. <b>인메모리 아키텍처 고도화:</b> 상품(Snack) 도메인에 맞는 성분, 중량, 알레르기 주의보 모델 확장 및 주문(Order) 데이터 구조 추가와 강아지 먹방 리뷰(Review) 레포지토리 구축.<br>
        3. <b>인터랙티브 기능 탑재:</b> 브랜드 스토리의 스크롤 구동 애니메이션 및 리뷰 피드에서의 실시간 고민별/반려견 크기별 다차원 필터 기능 탑재.<br>
        4. <b>관리자 비동기 연동:</b> 상품 목록에서 팝업 모달을 통해 특정 상품을 원클릭으로 열고, 기존 데이터를 조회(GET)한 뒤 즉석에서 내용을 수정하여 비동기(fetch POST)로 갱신하는 기능 완료.
    </p>

    <div class="page-break"></div>

    <!-- 2. 배치 및 공통 필터 -->
    <h1>2. 배치 및 공통 필터 소스 코드</h1>
    {sections_config_filter}

    <div class="page-break"></div>

    <!-- 3. DTO -->
    <h1>3. 백엔드 DTO 소스 코드</h1>
    {sections_dto}

    <div class="page-break"></div>

    <!-- 4. DAO -->
    <h1>4. 백엔드 DAO (레포지토리) 소스 코드</h1>
    {sections_dao}

    <div class="page-break"></div>

    <!-- 5. 컨트롤러 및 유틸 -->
    <h1>5. 백엔드 유틸리티 및 컨트롤러 서블릿 소스 코드</h1>
    {sections_controller}

    <div class="page-break"></div>

    <!-- 6. 레이아웃 -->
    <h1>6. 공통 레이아웃 컴포넌트 소스 코드</h1>
    {sections_layouts}

    <div class="page-break"></div>

    <!-- 7. 클라이언트 페이지 -->
    <h1>7. 쇼핑몰 구매자(Client) 페이지 소스 코드</h1>
    {sections_client}

    <div class="page-break"></div>

    <!-- 8. 어드민 페이지 -->
    <h1>8. 백오피스 관리자(Admin) 페이지 소스 코드</h1>
    {sections_admin}

    <div class="page-break"></div>

    <!-- 9. AI 협업 자체 평가 -->
    <h1>9. AI 협업 프로젝트 자체 평가 및 소감</h1>
    {self_evaluation_section}

</body>
</html>
"""

# Group categorization logic based on path
toc_categories = {
    "config_filter": [],
    "dto": [],
    "dao": [],
    "controller": [],
    "layouts": [],
    "client": [],
    "admin": []
}

sections_categories = {
    "config_filter": [],
    "dto": [],
    "dao": [],
    "controller": [],
    "layouts": [],
    "client": [],
    "admin": []
}

def determine_category(path):
    if "web.xml" in path or "filter" in path:
        return "config_filter"
    elif "dto" in path:
        return "dto"
    elif "dao" in path:
        return "dao"
    elif "controller" in path or "util" in path:
        return "controller"
    elif "layouts" in path:
        return "layouts"
    elif "client" in path:
        return "client"
    elif "admin" in path:
        return "admin"
    return "client"

# Process each file and construct HTML sections
for f_info in source_files:
    rel_path = f_info["path"]
    desc = f_info["description"]
    full_path = os.path.join(base_dir, rel_path)
    
    filename = os.path.basename(rel_path)
    category = determine_category(rel_path)
    
    code_content = ""
    if os.path.exists(full_path):
        try:
            with open(full_path, "r", encoding="utf-8") as f:
                code_content = f.read()
        except Exception as e:
            code_content = f"Error reading file: {str(e)}"
    else:
        code_content = f"File not found: {rel_path}"
        
    escaped_code = html.escape(code_content)
    
    # Add to TOC
    toc_line = f'        <li class="toc-item"><span>&nbsp;&nbsp;&nbsp;&nbsp;• {filename} ({rel_path})</span></li>'
    toc_categories[category].append(toc_line)
    
    # Add to Section Content
    section_html = f"""
    <div class="file-section">
        <h2>{filename}</h2>
        <div class="file-path">경로: {rel_path}</div>
        <div class="description"><b>파일 설명:</b> {desc}</div>
        <pre class="code-block">{escaped_code}</pre>
    </div>
    <div class="page-break"></div>
    """
    sections_categories[category].append(section_html)

# Join lists
toc_rendered = {}
sections_rendered = {}

for cat in toc_categories.keys():
    toc_rendered[cat] = "\\n".join(toc_categories[cat])
    sections_rendered[cat] = "\\n".join(sections_categories[cat])

# Populate report content
final_html = html_template.format(
    toc_config_filter=toc_rendered["config_filter"],
    toc_dto=toc_rendered["dto"],
    toc_dao=toc_rendered["dao"],
    toc_controller=toc_rendered["controller"],
    toc_layouts=toc_rendered["layouts"],
    toc_client=toc_rendered["client"],
    toc_admin=toc_rendered["admin"],
    sections_config_filter=sections_rendered["config_filter"],
    sections_dto=sections_rendered["dto"],
    sections_dao=sections_rendered["dao"],
    sections_controller=sections_rendered["controller"],
    sections_layouts=sections_rendered["layouts"],
    sections_client=sections_rendered["client"],
    sections_admin=sections_rendered["admin"],
    self_evaluation_section=self_evaluation
)

# Output filename
output_path = os.path.join(base_dir, "PetSnack_SourceCode_Report.doc")

try:
    with open(output_path, "w", encoding="utf-8") as out_f:
        out_f.write(final_html)
    print(f"Report generated successfully: {output_path}")
except Exception as e:
    print(f"Error writing report: {str(e)}")
