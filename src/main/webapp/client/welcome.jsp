<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.Date"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 프리미엄 수제 펫간식</title>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <!-- Hero Banner Section -->
        <section class="relative overflow-hidden py-24 sm:py-32">
            <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
                <div class="grid grid-cols-1 gap-y-16 lg:grid-cols-12 lg:gap-x-12 lg:items-center">
                    
                    <!-- Text Area -->
                    <div class="lg:col-span-6 space-y-6">
                        <span class="inline-flex items-center rounded-full bg-brand-sage/15 px-3 py-1 text-xs font-semibold text-brand-sage ring-1 ring-inset ring-brand-sage/20">
                            100% 천연 유기농 원재료
                        </span>
                        <h1 class="font-serif text-4xl font-semibold tracking-tight text-brand-charcoal sm:text-6xl leading-[1.15]">
                            반려동물에게 선물하는 <br />
                            <span class="text-brand-primary">건강하고 맛있는</span> 한 조각
                        </h1>
                        <p class="text-base text-brand-charcoal/70 leading-relaxed max-w-lg">
                            소중한 가족이 안심하고 즐길 수 있도록 방부제와 인공 색소를 일절 사용하지 않고, 오직 신선한 원재료 그대로 정성을 다해 직접 만듭니다.
                        </p>
                        <div class="flex items-center gap-x-4 pt-2">
                            <a href="./snacks.jsp"
                               class="rounded-md bg-brand-primary px-6 py-3 text-sm font-semibold text-white shadow-sm hover:bg-brand-primaryHover transition-all">
                                모든 간식 둘러보기
                            </a>
                            <a href="#" class="text-sm font-semibold leading-6 text-brand-charcoal hover:underline">
                                브랜드 스토리 읽기 <span aria-hidden="true">→</span>
                            </a>
                        </div>
                    </div>

                    <!-- Image Area -->
                    <div class="lg:col-span-6 flex justify-center relative">
                        <div class="relative w-full max-w-md aspect-[4/5] rounded-2xl overflow-hidden shadow-2xl border-8 border-white">
                            <img src="https://images.unsplash.com/photo-1537151625747-768eb6cf92b2?q=80&w=800&auto=format&fit=crop"
                                 alt="반려동물"
                                 class="w-full h-full object-cover" />
                        </div>
                        <div class="absolute bottom-6 -left-4 bg-white/95 backdrop-blur px-5 py-4 rounded-xl shadow-lg border border-brand-beige hidden sm:block">
                            <p class="text-[10px] text-brand-sage font-bold uppercase tracking-wider">오늘의 추천</p>
                            <p class="font-serif text-sm font-bold text-brand-charcoal">유기농 동결건조 연어 트릿</p>
                            <p class="text-xs text-brand-primary font-semibold mt-1">지금 인기 상승 중!</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Brand Values -->
        <section class="py-16 border-t border-brand-beige bg-white">
            <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
                <div class="grid grid-cols-1 gap-y-12 sm:grid-cols-3 sm:gap-x-8 text-center">
                    <div class="space-y-3">
                        <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-orange-50 text-brand-primary text-xl">&#127807;</div>
                        <h3 class="text-lg font-bold text-brand-charcoal">100% 천연 원료</h3>
                        <p class="text-sm text-stone-500 leading-relaxed px-6">방부제, 첨가제, 인공 색소를 단 1%도 넣지 않아 안심할 수 있습니다.</p>
                    </div>
                    <div class="space-y-3">
                        <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-orange-50 text-brand-primary text-xl">&#128080;</div>
                        <h3 class="text-lg font-bold text-brand-charcoal">정성 가득 수제 제조</h3>
                        <p class="text-sm text-stone-500 leading-relaxed px-6">전문 펫 셰프가 위생적인 환경에서 하나하나 온 정성을 다해 만듭니다.</p>
                    </div>
                    <div class="space-y-3">
                        <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-orange-50 text-brand-primary text-xl">&#128666;</div>
                        <h3 class="text-lg font-bold text-brand-charcoal">신선 안전 배송</h3>
                        <p class="text-sm text-stone-500 leading-relaxed px-6">주문 즉시 제조하여 신선함을 그대로 담아 안전하게 발송합니다.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Current Time badge -->
        <div class="text-center py-10">
            <%
                Date day = new java.util.Date();
                String am_pm = (day.getHours() < 12) ? "AM" : "PM";
                int hour = day.getHours() % 12;
                if(hour == 0) hour = 12;
                String CT = String.format("%02d:%02d:%02d %s", hour, day.getMinutes(), day.getSeconds(), am_pm);
            %>
            <span class="inline-flex items-center rounded-full bg-stone-100 px-4 py-2 text-xs font-semibold text-stone-600 shadow-sm border border-stone-200">
                현재 접속 시간: <%= CT %>
            </span>
        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp" %>

</body>
</html>
