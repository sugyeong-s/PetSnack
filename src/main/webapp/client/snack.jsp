<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="dto.Snack"%>
<%@ page import="dao.SnackRepository"%>
<%@ page import="util.ImageUtil"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 상세 설명</title>
    <script type="text/javascript">
        function addToCart() {
            var qty = document.getElementById("quantityInput").value;
            if (confirm("장바구니에 이 건강한 간식 " + qty + "개를 담으시겠습니까?")) {
                document.addForm.submit();
            }
        }
        function increaseQty() {
            var qtyInput = document.getElementById("quantityInput");
            var maxStock = parseInt(document.getElementById("maxStockValue").value);
            var currentQty = parseInt(qtyInput.value);
            if (currentQty < maxStock) {
                qtyInput.value = currentQty + 1;
            } else {
                alert("재고 수량을 초과할 수 없습니다.");
            }
        }
        function decreaseQty() {
            var qtyInput = document.getElementById("quantityInput");
            var currentQty = parseInt(qtyInput.value);
            if (currentQty > 1) {
                qtyInput.value = currentQty - 1;
            }
        }
    </script>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <%
            String id = request.getParameter("id");
            SnackRepository dao = SnackRepository.getInstance();
            Snack snack = dao.getSnackById(id);
            if (snack == null) {
                out.println("<script>alert('요청하신 간식을 찾을 수 없습니다.'); location.href='./snacks.jsp';</script>");
                return;
            }
        %>

        <div class="mx-auto max-w-7xl px-4 py-16 sm:px-6 lg:px-8">
            <div class="bg-white rounded-3xl p-6 sm:p-12 border border-brand-beige/55 shadow-sm max-w-5xl mx-auto">
                
                <div class="grid grid-cols-1 md:grid-cols-12 gap-12">
                    
                    <!-- Left: Image Area -->
                    <div class="md:col-span-5 flex justify-center">
                        <div class="w-full aspect-square rounded-2xl overflow-hidden bg-brand-beige/25 border border-brand-beige">
                            <img src="<%= ImageUtil.getSnackImage(request, snack) %>" 
                                 alt="<%= snack.getName() %>"
                                 class="w-full h-full object-cover" />
                        </div>
                    </div>

                    <!-- Right: Info Panel -->
                    <div class="md:col-span-7 flex flex-col justify-between">
                        <form name="addForm" action="./addCart.jsp?id=<%= snack.getSnackId() %>" method="post" class="space-y-6">
                            
                            <!-- Badges & Category -->
                            <div class="flex items-center gap-2">
                                <span class="px-2.5 py-1 text-xs font-semibold rounded bg-brand-sage/15 text-brand-sage">
                                    <%= snack.getCategory() %>
                                </span>
                                <span class="px-2.5 py-1 text-xs font-semibold rounded bg-orange-50 text-brand-primary">
                                    <%= snack.getCondition() != null && snack.getCondition().equals("New") ? "신선 입고" : "품절 임박" %>
                                </span>
                            </div>

                            <!-- Title & Price -->
                            <div class="space-y-2">
                                <h1 class="font-serif text-3xl sm:text-4xl font-bold tracking-tight text-brand-charcoal">
                                    <%= snack.getName() %>
                                </h1>
                                <p class="text-xs text-stone-400">품목번호: <%= snack.getSnackId() %></p>
                                <div class="flex items-baseline gap-2 pt-2">
                                    <span class="text-2xl font-bold text-brand-charcoal">
                                        <%= String.format("%,d", snack.getUnitPrice()) %>
                                    </span>
                                    <span class="text-sm font-semibold text-stone-500">원</span>
                                </div>
                            </div>

                            <!-- Divider -->
                            <div class="h-[1px] bg-brand-beige"></div>

                            <!-- Description -->
                            <p class="text-sm text-stone-600 leading-relaxed">
                                <%= snack.getDescription() %>
                            </p>

                            <!-- Specifications Box -->
                            <div class="bg-brand-bg rounded-2xl p-6 border border-brand-beige/55 space-y-4">
                                <div class="grid grid-cols-3 gap-2 text-xs">
                                    <span class="text-stone-400 font-medium">제조사 / 브랜드</span>
                                    <span class="col-span-2 text-brand-charcoal font-semibold">
                                        <%= snack.getManufacturer() %> / <%= snack.getBrand() %>
                                    </span>
                                </div>
                                <div class="grid grid-cols-3 gap-2 text-xs">
                                    <span class="text-stone-400 font-medium">중량 (g)</span>
                                    <span class="col-span-2 text-brand-charcoal font-semibold"><%= snack.getWeight() %>g</span>
                                </div>
                                <div class="grid grid-cols-3 gap-2 text-xs">
                                    <span class="text-stone-400 font-medium">주요 성분</span>
                                    <span class="col-span-2 text-brand-charcoal font-semibold">
                                        <%= snack.getIngredients() != null ? snack.getIngredients() : "상세 참조" %>
                                    </span>
                                </div>
                                <div class="grid grid-cols-3 gap-2 text-xs text-red-500">
                                    <span class="text-red-400 font-medium">알레르기 정보</span>
                                    <span class="col-span-2 font-semibold">
                                        <%= snack.getAllergyInfo() != null ? snack.getAllergyInfo() : "특이사항 없음" %>
                                    </span>
                                </div>
                                <div class="grid grid-cols-3 gap-2 text-xs">
                                    <span class="text-stone-400 font-medium">남은 재고</span>
                                    <span class="col-span-2 text-brand-charcoal font-semibold"><%= snack.getUnitsInStock() %>개</span>
                                </div>
                            </div>

                            <!-- Hidden input for max stock -->
                            <input type="hidden" id="maxStockValue" value="<%= snack.getUnitsInStock() %>" />

                            <!-- Quantity Selector -->
                            <div class="flex items-center justify-between bg-stone-50 p-4 rounded-2xl border border-brand-beige/55">
                                <span class="text-xs font-bold text-stone-500 uppercase">수량 선택</span>
                                <div class="flex items-center border border-stone-200 rounded-xl overflow-hidden bg-white shadow-sm w-32">
                                    <button type="button" onclick="decreaseQty()" 
                                            class="w-10 h-10 flex items-center justify-center font-bold text-stone-500 hover:bg-stone-50 transition">-</button>
                                    <input type="number" name="quantity" id="quantityInput" value="1" min="1" max="<%= snack.getUnitsInStock() %>" readonly
                                           class="w-12 h-10 border-0 bg-transparent text-center text-sm font-bold text-brand-charcoal focus:outline-none" />
                                    <button type="button" onclick="increaseQty()" 
                                            class="w-10 h-10 flex items-center justify-center font-bold text-stone-500 hover:bg-stone-50 transition">+</button>
                                </div>
                            </div>

                            <!-- Action Buttons -->
                            <div class="flex flex-col sm:flex-row gap-3 pt-2">
                                <button type="button" onclick="addToCart()"
                                        class="flex-1 h-12 bg-brand-primary hover:bg-brand-primaryHover text-white text-sm font-semibold rounded-xl shadow-sm transition">
                                    🛒 장바구니 담기
                                </button>
                                <a href="./snacks.jsp"
                                   class="h-12 px-6 flex items-center justify-center border border-stone-200 text-stone-500 text-sm font-semibold rounded-xl hover:bg-stone-50 transition">
                                    목록으로 가기
                                </a>
                            </div>

                        </form>
                    </div>

                </div>

            </div>
        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
