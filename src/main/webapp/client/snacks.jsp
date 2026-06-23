<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Snack"%>
<%@ page import="dao.SnackRepository"%>
<%@ page import="util.ImageUtil"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 모든 맛있는 간식</title>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-7xl px-4 py-16 sm:px-6 lg:px-8">
            
            <!-- Headline -->
            <div class="text-center max-w-xl mx-auto mb-12 space-y-3">
                <span class="text-xs font-bold uppercase tracking-wider text-brand-sage">Signature Treats</span>
                <h2 class="font-serif text-3xl sm:text-4xl font-semibold tracking-tight">수제 간식 컬렉션</h2>
                <div class="h-0.5 w-12 bg-brand-primary mx-auto my-3"></div>
                <p class="text-sm text-brand-charcoal/60 leading-relaxed">
                    사랑스러운 반려동물의 입맛과 건강을 책임질 최상급 엄선 간식 리스트입니다.
                </p>
            </div>

            <!-- Filter & Search Panel -->
            <div class="max-w-3xl mx-auto mb-16">
                <form action="./snacks.jsp" method="get" class="flex flex-col sm:flex-row gap-3 bg-white p-4 rounded-2xl shadow-sm border border-brand-beige">
                    <div class="sm:w-1/3">
                        <select name="category" class="w-full h-11 px-3 py-2 border-0 bg-stone-50 text-brand-charcoal rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary">
                            <option value="">모든 카테고리</option>
                            <option value="동결건조">동결건조</option>
                            <option value="건조간식">건조간식</option>
                            <option value="덴탈껌">덴탈껌</option>
                        </select>
                    </div>
                    <div class="flex-1">
                        <input type="text" name="search" placeholder="간식 이름을 입력해 주세요..." 
                               class="w-full h-11 px-4 border-0 bg-stone-50 text-brand-charcoal rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                    </div>
                    <div class="sm:w-28">
                        <button type="submit" class="w-full h-11 bg-brand-primary hover:bg-brand-primaryHover text-white text-sm font-semibold rounded-xl transition">
                            검색하기
                        </button>
                    </div>
                </form>
            </div>

            <%
                String categoryParam = request.getParameter("category");
                String searchParam = request.getParameter("search");
                
                SnackRepository dao = SnackRepository.getInstance();
                ArrayList<Snack> allSnacks = dao.getAllSnacks();
                ArrayList<Snack> filteredSnacks = new ArrayList<Snack>();

                for (Snack snack : allSnacks) {
                    boolean matchCategory = (categoryParam == null || categoryParam.isEmpty() || snack.getCategory().equals(categoryParam));
                    boolean matchSearch = (searchParam == null || searchParam.isEmpty() || snack.getName().contains(searchParam));
                    
                    if (matchCategory && matchSearch) {
                        filteredSnacks.add(snack);
                    }
                }
            %>

            <!-- Grid Layout -->
            <div class="grid grid-cols-1 gap-x-8 gap-y-12 sm:grid-cols-2 lg:grid-cols-3">
                <%
                    if (filteredSnacks.isEmpty()) {
                %>
                    <div class="col-span-full text-center py-20 bg-white rounded-2xl border border-brand-beige">
                        <p class="text-stone-400">원하시는 조건에 맞는 간식이 발견되지 않았습니다. &#128062;</p>
                        <a href="./snacks.jsp" class="inline-block mt-4 text-xs font-semibold text-brand-primary hover:underline">전체 보기</a>
                    </div>
                <%
                    } else {
                        for (Snack snack : filteredSnacks) {
                %>
                    <div class="group relative flex flex-col bg-white rounded-2xl overflow-hidden border border-brand-beige/40 shadow-sm hover:shadow-xl hover:-translate-y-1 transition-all duration-300">
                        
                        <!-- Image Area -->
                        <div class="aspect-[4/3] w-full overflow-hidden bg-brand-beige/25 relative">
                            <img src="<%= ImageUtil.getSnackImage(request, snack) %>" 
                                 alt="<%= snack.getName() %>"
                                 class="h-full w-full object-cover object-center group-hover:scale-105 transition-transform duration-500" />
                            
                            <span class="absolute top-4 left-4 inline-flex items-center rounded-md bg-white/95 backdrop-blur px-2.5 py-1 text-xs font-semibold text-brand-charcoal shadow-sm">
                                <%= snack.getCategory() %>
                            </span>
                        </div>

                        <!-- Product Specs -->
                        <div class="p-6 flex-1 flex flex-col justify-between space-y-4">
                            <div class="space-y-2">
                                <div class="flex items-center justify-between text-xs text-brand-charcoal/50 font-medium">
                                    <span><%= snack.getBrand() %></span>
                                    <span><%= snack.getWeight() %>g</span>
                                </div>
                                <h3 class="font-serif text-lg font-medium text-brand-charcoal group-hover:text-brand-primary transition-colors">
                                    <a href="./snack.jsp?id=<%= snack.getSnackId() %>">
                                        <%= snack.getName() %>
                                    </a>
                                </h3>
                                <p class="text-xs text-brand-charcoal/60 line-clamp-2 leading-relaxed">
                                    <%= snack.getDescription() %>
                                </p>
                            </div>

                            <div class="flex items-center justify-between pt-4 border-t border-brand-beige/35">
                                <span class="text-lg font-bold text-brand-charcoal">
                                    <%= String.format("%,d", snack.getUnitPrice()) %>원
                                </span>
                                
                                <a href="./snack.jsp?id=<%= snack.getSnackId() %>" 
                                   class="inline-flex items-center justify-center h-9 w-9 rounded-full bg-brand-beige/40 text-brand-charcoal hover:bg-brand-primary hover:text-white transition-all">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M12 4v16m8-8H4" />
                                    </svg>
                                </a>
                            </div>
                        </div>

                    </div>
                <%
                        }
                    }
                %>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
