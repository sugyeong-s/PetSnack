<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Snack"%>
<%@ page import="util.ImageUtil"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 장바구니</title>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-7xl px-4 py-16 sm:px-6 lg:px-8">
            
            <!-- Headline -->
            <div class="text-center max-w-xl mx-auto mb-12 space-y-3">
                <span class="text-xs font-bold uppercase tracking-wider text-brand-sage">My Cart</span>
                <h2 class="font-serif text-3xl sm:text-4xl font-semibold tracking-tight">장바구니 목록</h2>
                <div class="h-0.5 w-12 bg-brand-primary mx-auto my-3"></div>
                <p class="text-sm text-brand-charcoal/60">선택하신 영양 만점 수제 간식 목록입니다. &#128062;</p>
            </div>

            <!-- Table Container -->
            <div class="max-w-4xl mx-auto">
                <div class="bg-white rounded-3xl p-6 sm:p-8 border border-brand-beige shadow-sm overflow-hidden">
                    
                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-sm text-stone-600 divide-y divide-stone-100">
                            <thead>
                                <tr class="text-xs font-bold uppercase text-stone-400">
                                    <th scope="col" class="pb-4">간식 정보</th>
                                    <th scope="col" class="pb-4 text-right">가격</th>
                                    <th scope="col" class="pb-4 text-center">수량</th>
                                    <th scope="col" class="pb-4 text-right">소계</th>
                                    <th scope="col" class="pb-4 text-center"><span class="sr-only">삭제</span></th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-stone-100">
                                <%
                                    int sum = 0;
                                    ArrayList<Snack> cartList = (ArrayList<Snack>) session.getAttribute("cartlist");
                                    if (cartList == null || cartList.isEmpty()) {
                                %>
                                    <tr>
                                        <td colspan="5" class="py-12 text-center text-stone-400">
                                            장바구니가 비어 있습니다. 맛있는 간식을 담아주세요! &#128062;
                                        </td>
                                    </tr>
                                <%
                                    } else {
                                        for (int i = 0; i < cartList.size(); i++) {
                                            Snack snack = cartList.get(i);
                                            int total = snack.getUnitPrice() * snack.getQuantity();
                                            sum += total;
                                %>
                                    <tr class="group hover:bg-stone-50/40 transition-colors">
                                        <td class="py-4">
                                            <div class="flex items-center gap-4">
                                                <div class="h-14 w-14 rounded-xl overflow-hidden bg-brand-beige/25 border border-brand-beige/50 shrink-0">
                                                    <img src="<%= ImageUtil.getSnackImage(request, snack) %>" 
                                                         alt="<%= snack.getName() %>"
                                                         class="h-full w-full object-cover" />
                                                </div>
                                                <div>
                                                    <p class="font-semibold text-brand-charcoal"><%= snack.getName() %></p>
                                                    <p class="text-[10px] text-stone-400 mt-0.5"><%= snack.getBrand() %> | <%= snack.getWeight() %>g</p>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="py-4 text-right font-medium text-brand-charcoal">
                                            <%= String.format("%,d", snack.getUnitPrice()) %>원
                                        </td>
                                        <td class="py-4 text-center font-medium text-brand-charcoal">
                                            <%= snack.getQuantity() %>개
                                        </td>
                                        <td class="py-4 text-right font-bold text-brand-primary">
                                            <%= String.format("%,d", total) %>원
                                        </td>
                                        <td class="py-4 text-center">
                                            <a href="./removeCart.jsp?id=<%= snack.getSnackId() %>" 
                                               class="inline-block text-xs font-semibold text-red-500 hover:text-red-700 transition">
                                                삭제
                                            </a>
                                        </td>
                                    </tr>
                                <%
                                        }
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>

                    <% if (cartList != null && !cartList.isEmpty()) { %>
                    <!-- Cart Summary Footer -->
                    <div class="flex items-center justify-between border-t border-brand-beige pt-6 mt-6">
                        <span class="text-sm font-semibold text-brand-charcoal">총 결제 예정액</span>
                        <span class="text-2xl font-bold text-brand-charcoal"><%= String.format("%,d", sum) %>원</span>
                    </div>
                    <% } %>

                    <!-- Action buttons -->
                    <div class="flex flex-col sm:flex-row justify-between items-center gap-4 mt-8 pt-4 border-t border-stone-100">
                        <a href="./snacks.jsp" 
                           class="w-full sm:w-auto h-11 px-6 flex items-center justify-center border border-stone-200 text-stone-500 text-sm font-semibold rounded-xl hover:bg-stone-50 transition">
                            ← 쇼핑 계속하기
                        </a>
                        <% if (cartList != null && !cartList.isEmpty()) { %>
                        <div class="flex w-full sm:w-auto gap-3">
                            <a href="./deleteCart.jsp" 
                               class="flex-1 sm:flex-initial h-11 px-5 flex items-center justify-center border border-red-200 text-red-500 text-sm font-semibold rounded-xl hover:bg-red-50 transition">
                                장바구니 비우기
                            </a>
                            <a href="#" onclick="alert('주문 기능은 데모 버전에서 준비 중입니다.');"
                               class="flex-1 sm:flex-initial h-11 px-6 flex items-center justify-center bg-brand-primary hover:bg-brand-primaryHover text-white text-sm font-semibold rounded-xl shadow-sm transition">
                                주문결제하기
                            </a>
                        </div>
                        <% } %>
                    </div>

                </div>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
