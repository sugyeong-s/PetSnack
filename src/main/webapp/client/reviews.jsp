<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Review"%>
<%@ page import="dao.ReviewRepository"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 고객 솔직 후기</title>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-7xl px-4 py-16 sm:px-6 lg:px-8 space-y-16">
            
            <!-- Headline -->
            <div class="text-center max-w-xl mx-auto space-y-4">
                <span class="text-xs font-bold uppercase tracking-wider text-brand-sage">Genuine Reviews</span>
                <h1 class="font-serif text-3xl sm:text-4xl font-semibold tracking-tight text-brand-charcoal">
                    소중한 아이들의 생생한 먹방 후기
                </h1>
                <div class="h-0.5 w-12 bg-brand-primary mx-auto my-3"></div>
                <p class="text-sm text-brand-charcoal/60 leading-relaxed">
                    PetSnack을 직접 급여해 보신 집사님들의 정성 어린 후기와 만족도 점수입니다.
                </p>
            </div>

            <!-- Review Stats Summary Card -->
            <div class="bg-white rounded-3xl p-8 border border-brand-beige shadow-sm max-w-4xl mx-auto grid grid-cols-1 md:grid-cols-3 gap-8 items-center divide-y md:divide-y-0 md:divide-x divide-stone-100 text-center">
                <!-- Stat 1: Avg Rating -->
                <div class="space-y-2 py-4 md:py-0">
                    <p class="text-xs font-bold uppercase text-stone-400">평균 만족도 평점</p>
                    <p class="text-4xl font-bold text-brand-charcoal">4.9 / 5.0</p>
                    <div class="flex justify-center text-amber-400 text-lg">
                        ★★★★★
                    </div>
                </div>
                <!-- Stat 2: Total Reviews -->
                <div class="space-y-2 py-4 md:py-0">
                    <p class="text-xs font-bold uppercase text-stone-400">전체 구매 후기 수</p>
                    <p class="text-4xl font-bold text-brand-charcoal">1,480건</p>
                    <p class="text-xs text-stone-400">실제 구매 고객 98%가 긍정적 답변</p>
                </div>
                <!-- Stat 3: Recommendation -->
                <div class="space-y-2 py-4 md:py-0">
                    <p class="text-xs font-bold uppercase text-stone-400">재구매 의사 비율</p>
                    <p class="text-4xl font-bold text-brand-charcoal">94.8%</p>
                    <p class="text-xs text-stone-400">집사 10명 중 9명이 다시 주문</p>
                </div>
            </div>

            <!-- Interactive Filters (Growth PM / CRO Spec) -->
            <div class="max-w-5xl mx-auto bg-white rounded-3xl p-6 border border-brand-beige shadow-sm space-y-6">
                <!-- Concern Filters -->
                <div class="space-y-3">
                    <p class="text-xs font-bold text-stone-400 uppercase tracking-wider flex items-center gap-1.5 justify-center md:justify-start">
                        <span>🎯</span> 주요 고민별 후기 필터
                    </p>
                    <div class="flex flex-wrap gap-2 justify-center md:justify-start">
                        <button class="filter-btn active px-4 py-2 rounded-full text-xs font-semibold bg-brand-primary text-white transition-all shadow-sm" data-filter="all">
                            전체 후기
                        </button>
                        <button class="filter-btn px-4 py-2 rounded-full text-xs font-semibold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-filter="taste">
                            😋 입맛까다로움
                        </button>
                        <button class="filter-btn px-4 py-2 rounded-full text-xs font-semibold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-filter="tears">
                            😢 눈물자국 개선
                        </button>
                        <button class="filter-btn px-4 py-2 rounded-full text-xs font-semibold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-filter="dental">
                            🦷 치석/양치질
                        </button>
                        <button class="filter-btn px-4 py-2 rounded-full text-xs font-semibold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-filter="delivery">
                            📦 신선배송/포장
                        </button>
                    </div>
                </div>

                <!-- Divider -->
                <div class="h-px bg-stone-100 w-full"></div>

                <!-- Pet Size Filters -->
                <div class="space-y-3">
                    <p class="text-xs font-bold text-stone-400 uppercase tracking-wider flex items-center gap-1.5 justify-center md:justify-start">
                        <span>🐕</span> 반려견 크기별 필터
                    </p>
                    <div class="flex flex-wrap gap-2 justify-center md:justify-start">
                        <button class="size-btn active px-3.5 py-1.5 rounded-full text-[11px] font-bold bg-brand-charcoal text-white transition-all" data-size="all">
                            🐾 전체 크기
                        </button>
                        <button class="size-btn px-3.5 py-1.5 rounded-full text-[11px] font-bold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-size="small">
                            🐕 소형견 (~5kg)
                        </button>
                        <button class="size-btn px-3.5 py-1.5 rounded-full text-[11px] font-bold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-size="medium">
                            🐕 중형견 (5~15kg)
                        </button>
                        <button class="size-btn px-3.5 py-1.5 rounded-full text-[11px] font-bold bg-stone-50 border border-brand-beige/50 text-brand-charcoal hover:bg-brand-beige/10 transition-all" data-size="large">
                            🐕 대형견 (15kg~)
                        </button>
                    </div>
                </div>
            </div>

            <!-- Reviews Card Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-8 max-w-5xl mx-auto">
                <%
                    ReviewRepository reviewRepo = ReviewRepository.getInstance();
                    ArrayList<Review> allReviews = reviewRepo.getAllReviews();
                    for (Review rev : allReviews) {
                %>
                <!-- Review Card -->
                <div class="review-card bg-white rounded-3xl p-6 border border-brand-beige/50 shadow-sm flex flex-col justify-between space-y-6 transition-all duration-300" data-concern="<%= rev.getConcern() %>" data-size="<%= rev.getSize() %>">
                    <div class="space-y-4">
                        <div class="flex items-center justify-between">
                            <span class="text-amber-400 text-sm">
                                <%
                                    for (int s = 0; s < rev.getRating(); s++) {
                                        out.print("★");
                                    }
                                    for (int s = rev.getRating(); s < 5; s++) {
                                        out.print("☆");
                                    }
                                %>
                            </span>
                            <span class="text-[10px] text-stone-400"><%= rev.getDate() %></span>
                        </div>
                        
                        <div class="flex gap-4">
                            <!-- Left: Review Content Text -->
                            <div class="flex-1 space-y-2">
                                <span class="px-2 py-0.5 rounded-full bg-brand-beige/35 text-[9px] font-bold text-brand-charcoal/80">
                                    <%= rev.getBreed() %> · <%= rev.getWeight() %> · <%= rev.getAge() %> · <%= rev.getConcernTag() %> 고민
                                </span>
                                <h4 class="font-serif font-bold text-brand-charcoal text-sm pt-1"><%= rev.getTitle() %></h4>
                                <p class="text-[11px] text-brand-charcoal font-semibold mt-1">구매상품: <span class="font-bold"><%= rev.getSnackName() %></span></p>
                                <p class="text-xs text-stone-600 leading-relaxed pt-1">
                                    <%= rev.getContent() %>
                                </p>
                            </div>
                            
                            <!-- Right: Dog Image -->
                            <div class="w-20 h-20 rounded-2xl overflow-hidden flex-shrink-0 border border-brand-beige/30 shadow-sm bg-stone-50">
                                <img src="<%= rev.getAvatarUrl() %>" alt="반려견" class="w-full h-full object-cover" />
                            </div>
                        </div>

                        <div class="flex flex-wrap gap-1.5 pt-2 border-t border-stone-50">
                            <%
                                String[] hashtags = rev.getHashtags();
                                for (String tag : hashtags) {
                            %>
                            <span class="px-2 py-0.5 rounded-md bg-stone-100 text-[10px] font-semibold text-stone-500">#<%= tag %></span>
                            <%
                                }
                            %>
                        </div>
                    </div>
                    
                    <!-- Reviewer Info -->
                    <div class="flex items-center gap-2 pt-2 border-t border-brand-beige/25">
                        <span class="text-xs font-bold text-brand-charcoal"><%= rev.getAuthorName() %></span>
                        <span class="text-[10px] text-stone-400">| <%= rev.getAuthorRegion() %></span>
                    </div>
                </div>
                <%
                    }
                %>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

    <!-- Review Filtering JavaScript -->
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const filterBtns = document.querySelectorAll(".filter-btn");
            const sizeBtns = document.querySelectorAll(".size-btn");
            const reviewCards = document.querySelectorAll(".review-card");

            let currentConcern = "all";
            let currentSize = "all";

            function filterReviews() {
                reviewCards.forEach(card => {
                    const cardConcern = card.getAttribute("data-concern");
                    const cardSize = card.getAttribute("data-size");

                    const matchConcern = (currentConcern === "all" || cardConcern === currentConcern);
                    const matchSize = (currentSize === "all" || cardSize === currentSize);

                    if (matchConcern && matchSize) {
                        card.style.display = "flex";
                        setTimeout(() => {
                            card.style.opacity = "1";
                            card.style.transform = "scale(1)";
                        }, 50);
                    } else {
                        card.style.opacity = "0";
                        card.style.transform = "scale(0.95)";
                        setTimeout(() => {
                            card.style.display = "none";
                        }, 300);
                    }
                });
            }

            // Click Handlers for Concern Buttons
            filterBtns.forEach(btn => {
                btn.addEventListener("click", function() {
                    filterBtns.forEach(b => {
                        b.classList.remove("active", "bg-brand-primary", "text-white");
                        b.classList.add("bg-stone-50", "text-brand-charcoal");
                    });
                    this.classList.add("active", "bg-brand-primary", "text-white");
                    this.classList.remove("bg-stone-50", "text-brand-charcoal");
                    
                    currentConcern = this.getAttribute("data-filter");
                    filterReviews();
                });
            });

            // Click Handlers for Size Buttons
            sizeBtns.forEach(btn => {
                btn.addEventListener("click", function() {
                    sizeBtns.forEach(b => {
                        b.classList.remove("active", "bg-brand-charcoal", "text-white");
                        b.classList.add("bg-stone-50", "text-brand-charcoal");
                    });
                    this.classList.add("active", "bg-brand-charcoal", "text-white");
                    this.classList.remove("bg-stone-50", "text-brand-charcoal");

                    currentSize = this.getAttribute("data-size");
                    filterReviews();
                });
            });
        });
    </script>
</body>
</html>
