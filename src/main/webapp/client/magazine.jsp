<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>사료 거부하는 입 짧은 강아지를 위한 기호성 극복 팁 3가지 | PetSnack 매거진</title>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <!-- Article Container -->
        <article class="mx-auto max-w-4xl px-4 py-16 sm:px-6 lg:px-8 space-y-12">
            
            <!-- Category and Meta -->
            <div class="text-center space-y-3">
                <span class="inline-flex items-center rounded-full bg-brand-sage/15 px-3 py-1 text-xs font-semibold text-brand-sage ring-1 ring-inset ring-brand-sage/20">
                    Nutrition & Health
                </span>
                <h1 class="font-serif text-3xl sm:text-4xl font-bold tracking-tight text-brand-charcoal leading-tight">
                    사료 거부하는 입 짧은 강아지를 위한 <br />기호성 극복 팁 3가지
                </h1>
                <p class="text-xs text-stone-400 mt-2">
                    작성자: 퓨어네이처 영양연구소 셰프 김민지 | 등록일: 2026.06.23
                </p>
                <div class="h-0.5 w-16 bg-brand-primary mx-auto my-4"></div>
            </div>

            <!-- Hero Image -->
            <div class="relative w-full aspect-[16/9] rounded-3xl overflow-hidden shadow-md">
                <img src="<%= request.getContextPath() %>/resources/images/dognotlike.jpg" 
                     alt="사료 거부 강아지" 
                     class="w-full h-full object-cover" />
            </div>

            <!-- Introduction -->
            <div class="text-sm sm:text-base text-stone-600 leading-relaxed space-y-6 max-w-3xl mx-auto">
                <p>
                    많은 집사님들이 겪는 가장 큰 고민 중 하나는 바로 **"사료를 거부하는 반려견"**과의 아침·저녁 전쟁입니다. 아무리 몸에 좋은 고급 사료를 사주어도 냄새만 쓱 맡고 등을 돌리는 아이를 보면 걱정과 속상함이 밀려오기 마련입니다.
                </p>
                <p>
                    강아지가 갑자기 사료를 거부하는 이유는 단순히 투정을 부리는 것일 수도 있지만, 사료의 기름이 산패하여 불쾌한 냄새가 나거나, 지나치게 잦은 간식 급여로 인해 입맛이 길들여졌기 때문일 수 있습니다. 오늘은 퓨어네이처 영양연구소에서 제안하는 **현실적이고 안전한 기호성 극복 팁 3가지**를 소개합니다.
                </p>
            </div>

            <!-- Content Section 1 -->
            <div class="space-y-4 max-w-3xl mx-auto border-t border-brand-beige/50 pt-8">
                <h2 class="font-serif text-xl sm:text-2xl font-bold text-brand-charcoal flex items-center gap-2">
                    <span class="text-brand-primary">1.</span> 사료를 살짝 데워 코를 자극하세요
                </h2>
                <div class="text-sm sm:text-base text-stone-600 leading-relaxed space-y-4">
                    <p>
                        반려동물은 맛을 느끼는 미뢰의 수보다 **냄새를 맡는 후각 세포가 수만 배 더 발달**해 있습니다. 따라서 기호성을 결정하는 가장 큰 요인은 바로 '향기'입니다.
                    </p>
                    <p class="bg-brand-beige/15 border-l-4 border-brand-primary p-4 rounded-r-xl text-xs sm:text-sm text-stone-700 italic">
                        "건식 사료를 전자레인지에 약 10~15초 정도 살짝 돌리거나, 40도 안팎의 따뜻한 물을 두 스푼 정도 섞어주면 사료 내 고기 기름과 영양소의 향이 주변으로 풍부하게 퍼져 강아지의 식욕을 본능적으로 돋웁니다."
                    </p>
                </div>
            </div>

            <!-- Content Section 2 -->
            <div class="space-y-4 max-w-3xl mx-auto border-t border-brand-beige/50 pt-8">
                <h2 class="font-serif text-xl sm:text-2xl font-bold text-brand-charcoal flex items-center gap-2">
                    <span class="text-brand-primary">2.</span> 천연 유기농 동결건조 트릿을 토핑으로 솔솔
                </h2>
                <div class="text-sm sm:text-base text-stone-600 leading-relaxed space-y-4">
                    <p>
                        매일 똑같은 건식 사료 질감에 싫증을 느끼는 아이들에게는 **동결건조 트릿을 가루로 내어 토핑**으로 뿌려주는 것이 매우 효과적입니다. 화학 방부제나 인공 시럽이 들어간 캔 간식 대신, 천연 원물 100% 트릿을 뿌려주면 영양소 파괴 없이 기호성을 수배로 끌어올립니다.
                    </p>
                    <p>
                        특히 연어나 북어처럼 향이 짙고 풍부한 트릿을 손가락 끝으로 살짝 으깨어 사료 위에 고루 비벼주면, 사료 알갱이마다 맛있는 원물 향이 입혀져 편식을 즉시 예방할 수 있습니다.
                    </p>
                </div>
            </div>

            <!-- Content Section 3 -->
            <div class="space-y-4 max-w-3xl mx-auto border-t border-brand-beige/50 pt-8">
                <h2 class="font-serif text-xl sm:text-2xl font-bold text-brand-charcoal flex items-center gap-2">
                    <span class="text-brand-primary">3.</span> 따뜻하고 부드러운 수제 화식을 섞어주세요
                </h2>
                <div class="text-sm sm:text-base text-stone-600 leading-relaxed space-y-4">
                    <p>
                        마지막 방법은 가장 확실하고 건강한 **'수제 화식 믹싱'** 기법입니다. 수분 함량이 높은 화식 자연식을 기존 사료의 20%~30% 정도 혼합해 비벼주는 것입니다.
                    </p>
                    <p>
                        화식은 원물을 고온 스팀으로 조리하여 육즙이 풍부하고 식감이 부드럽습니다. 건조하고 퍽퍽한 사료만 먹던 아이들에게 깊은 풍미를 더해줄 뿐만 아니라, 자연스럽게 음수량을 충족시켜 주어 신장이나 요로기 질환 예방에도 탁월한 이중 효과를 냅니다.
                    </p>
                </div>
            </div>

            <!-- Product Call to Action Card (CRO Focus) -->
            <div class="bg-white rounded-3xl p-8 border border-brand-beige shadow-sm max-w-3xl mx-auto space-y-6 text-center">
                <h3 class="font-serif text-lg sm:text-xl font-bold text-brand-charcoal">
                    연구원이 추천하는 기호성 극대화 영양 토핑 리스트
                </h3>
                <p class="text-xs text-stone-500 leading-relaxed max-w-xl mx-auto">
                    퓨어네이처의 시그니처 간식들로 반려견의 입맛을 되살려주세요. 유기농 연어 트릿과 수제 화식은 인공 합성 첨가물이 없어 안전합니다.
                </p>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <!-- Recommendation 1 -->
                    <div class="bg-brand-bg/40 p-5 rounded-2xl border border-brand-beige/35 flex flex-col justify-between items-center text-center space-y-3">
                        <span class="text-2xl">🐟</span>
                        <div>
                            <h4 class="text-sm font-bold text-brand-charcoal">유기농 연어 트릿</h4>
                            <p class="text-[10px] text-stone-400 mt-1">부셔서 토핑용으로 쓰기 좋은 동결건조 간식</p>
                        </div>
                        <a href="./snacks.jsp?category=동결건조" class="px-4 py-1.5 bg-brand-primary hover:bg-brand-primaryHover text-white text-[10px] font-bold rounded-lg transition shadow-sm">
                            자세히 보기
                        </a>
                    </div>
                    <!-- Recommendation 2 -->
                    <div class="bg-brand-bg/40 p-5 rounded-2xl border border-brand-beige/35 flex flex-col justify-between items-center text-center space-y-3">
                        <span class="text-2xl">🍲</span>
                        <div>
                            <h4 class="text-sm font-bold text-brand-charcoal">수제 자연식/화식 컬렉션</h4>
                            <p class="text-[10px] text-stone-400 mt-1">사료 위에 비벼주는 촉촉한 스팀 조리 자연식</p>
                        </div>
                        <a href="./snacks.jsp?category=자연식" class="px-4 py-1.5 bg-brand-primary hover:bg-brand-primaryHover text-white text-[10px] font-bold rounded-lg transition shadow-sm">
                            자세히 보기
                        </a>
                    </div>
                </div>
            </div>

        </article>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
