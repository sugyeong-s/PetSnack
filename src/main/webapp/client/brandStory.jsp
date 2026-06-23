<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 브랜드 스토리</title>
    <style>
        .scroll-reveal {
            opacity: 0;
            transform: translateY(30px);
            transition: opacity 0.8s cubic-bezier(0.16, 1, 0.3, 1), transform 0.8s cubic-bezier(0.16, 1, 0.3, 1);
            will-change: transform, opacity;
        }
        .scroll-reveal.active {
            opacity: 1;
            transform: translateY(0);
        }
        .delay-100 { transition-delay: 100ms; }
        .delay-200 { transition-delay: 200ms; }
        .delay-300 { transition-delay: 300ms; }
    </style>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-7xl px-4 py-16 sm:px-6 lg:px-8 space-y-20">
            
            <!-- Hero Heading -->
            <div class="text-center max-w-2xl mx-auto space-y-4 scroll-reveal">
                <span class="text-xs font-bold uppercase tracking-wider text-brand-sage">Our Philosophy</span>
                <h1 class="font-serif text-4xl sm:text-5xl font-semibold tracking-tight text-brand-charcoal">
                    사랑하는 아이에게 주는 <br />
                    세상에서 가장 건강한 간식
                </h1>
                <div class="h-0.5 w-16 bg-brand-primary mx-auto my-4"></div>
                <p class="text-sm text-brand-charcoal/60 leading-relaxed">
                    PetSnack은 단순한 펫푸드를 넘어, 반려동물의 생애 주기에 가장 어울리는 순수한 건강을 연구합니다.
                </p>
            </div>

            <!-- Story Detail Asymmetric Grid -->
            <div class="grid grid-cols-1 md:grid-cols-12 gap-12 items-center">
                <!-- Left Text -->
                <div class="md:col-span-6 space-y-6 scroll-reveal">
                    <h2 class="font-serif text-2xl sm:text-3xl font-bold tracking-tight text-brand-charcoal">
                        "내가 먹지 못하는 것은 <br />반려동물에게도 주지 않습니다."
                    </h2>
                    <p class="text-sm text-stone-600 leading-relaxed">
                        PetSnack의 이야기는 반려견 '보리'가 원인 불명의 알레르기로 고생하던 시절에서 시작되었습니다. 시중의 인공 조미료가 섞인 간식 대신, 오직 신선한 원물만을 선별해 집에서 직접 건조해 주기 시작하면서 아이의 눈물자국과 피부 붉어짐이 눈에 띄게 완화되었습니다.
                    </p>
                    <p class="text-sm text-stone-600 leading-relaxed">
                        이 작은 기적을 더 많은 반려동물들과 나누고 싶다는 신념 하나로, 2026년 우리는 화학 합성 보존료와 감미료를 100% 배제한 프리미엄 수제 홈메이드 브랜드 'PetSnack'을 설립하였습니다.
                    </p>
                </div>
                
                <!-- Right Image -->
                <div class="md:col-span-6 flex justify-center scroll-reveal delay-200">
                    <div class="relative w-full max-w-md aspect-[4/3] rounded-3xl overflow-hidden shadow-lg border-4 border-white">
                        <img src="<%= request.getContextPath() %>/resources/images/story.jpg" 
                             alt="강아지 수제간식스토리" 
                             class="w-full h-full object-cover" />
                    </div>
                </div>
            </div>

            <!-- Three Core Principles (Styled Cards) -->
            <div class="space-y-10 pt-10 border-t border-brand-beige">
                <h3 class="font-serif text-2xl sm:text-3xl font-bold text-center text-brand-charcoal scroll-reveal">
                    우리가 타협하지 않는 3가지 약속
                </h3>
                
                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <!-- Core 1 -->
                    <div class="bg-white p-8 rounded-3xl border border-brand-beige/50 shadow-sm space-y-4 scroll-reveal delay-100">
                        <span class="text-3xl">🌿</span>
                        <h4 class="text-lg font-bold text-brand-charcoal">1. 무첨가 원칙 (Zero Additives)</h4>
                        <p class="text-xs text-stone-500 leading-relaxed">
                            방부제, 인공 색소, 향료, 화학 감미료 및 알레르기를 유발하는 글루텐 성분을 일절 사용하지 않습니다. 자연 원물 100% 그대로를 고집합니다.
                        </p>
                    </div>
                    <!-- Core 2 -->
                    <div class="bg-white p-8 rounded-3xl border border-brand-beige/50 shadow-sm space-y-4 scroll-reveal delay-200">
                        <span class="text-3xl">👩‍🍳</span>
                        <h4 class="text-lg font-bold text-brand-charcoal">2. 펫 전문 셰프의 수제 조리</h4>
                        <p class="text-xs text-stone-500 leading-relaxed">
                            모든 건조와 포장 전 공정은 기계식 대량 생산 대신, 펫 베이커리 전문 자격증을 보유한 셰프들의 세심한 수작업으로 위생적인 키친에서 이루어집니다.
                        </p>
                    </div>
                    <!-- Core 3 -->
                    <div class="bg-white p-8 rounded-3xl border border-brand-beige/50 shadow-sm space-y-4 scroll-reveal delay-300">
                        <span class="text-3xl">🌡️</span>
                        <h4 class="text-lg font-bold text-brand-charcoal">3. 영양 보존 저온 건조 방식</h4>
                        <p class="text-xs text-stone-500 leading-relaxed">
                            영양소 파괴를 최소화하기 위해 고온 가공 대신 40℃~60℃ 사이의 저온에서 서서히 바람을 쐬어 건조합니다. 맛과 쫄깃함을 한껏 살려냅니다.
                        </p>
                    </div>
                </div>
            </div>

            <!-- Kitchen callout -->
            <div class="bg-brand-beige/25 rounded-3xl p-8 sm:p-12 text-center border border-brand-beige/40 scroll-reveal">
                <h3 class="font-serif text-xl font-bold text-brand-charcoal mb-4">공개 가능한 깨끗한 오픈 키친</h3>
                <p class="text-xs text-stone-600 leading-relaxed max-w-2xl mx-auto mb-6">
                    PetSnack은 매일 아침 조리 도구의 스팀 살균 소독 및 공기 제균 시스템을 가동하여 아기 이유식을 만드는 마음으로 청결하게 작업합니다. 고객 여러분의 사랑을 최고의 건강으로 보답하겠습니다.
                </p>
                <a href="./snacks.jsp" class="inline-flex items-center justify-center px-6 py-2.5 bg-brand-primary hover:bg-brand-primaryHover text-white text-xs font-semibold rounded-xl transition shadow-sm">
                    건강한 간식 보러가기
                </a>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

    <!-- Scroll Reveal JavaScript -->
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const revealElements = document.querySelectorAll(".scroll-reveal");
            
            const observer = new IntersectionObserver((entries, observer) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add("active");
                        observer.unobserve(entry.target);
                    }
                });
            }, {
                threshold: 0.1,
                rootMargin: "0px 0px -50px 0px"
            });
            
            revealElements.forEach(el => observer.observe(el));
        });
    </script>
</body>
</html>
