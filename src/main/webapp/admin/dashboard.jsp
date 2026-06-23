<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Snack"%>
<%@ page import="dao.SnackRepository"%>
<%@ page import="dto.Order"%>
<%@ page import="dao.OrderRepository"%>
<%
    // Security Guard: Check ADMIN role
    String userRole = (String) session.getAttribute("userRole");
    if (!"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    
    SnackRepository repository = SnackRepository.getInstance();
    ArrayList<Snack> snacksList = repository.getAllSnacks();

    OrderRepository orderRepository = OrderRepository.getInstance();
    ArrayList<Order> orderList = orderRepository.getAllOrders();

    // Calculate dynamic stats from real OrderRepository data
    int newOrdersCount = 0;
    int pendingDeliveryCount = 0;
    int lowStockCount = 0;
    int todaySalesSum = 0;
    for (Order order : orderList) {
        if ("결제완료".equals(order.getStatus())) {
            newOrdersCount++;
        } else if ("배송준비중".equals(order.getStatus())) {
            pendingDeliveryCount++;
        }
        
        // Sum total price of active orders as demo sales stats
        todaySalesSum += order.getTotalPrice();
    }
    for (Snack snack : snacksList) {
        if (snack.getUnitsInStock() < 10) {
            lowStockCount++;
        }
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 관리자 대시보드</title>
</head>
<body class="bg-stone-50 text-stone-900 min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8 space-y-8">
            
            <!-- Dashboard Top Action Header -->
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center border-b border-stone-200 pb-6 gap-4">
                <div class="flex items-center gap-3">
                    <!-- Admin Avatar Mock -->
                    <div class="h-12 w-12 rounded-full bg-brand-primary/10 border border-brand-primary/20 flex items-center justify-center font-bold text-brand-primary">
                        AD
                    </div>
                    <div>
                        <div class="flex items-center gap-2">
                            <h1 class="text-xl font-bold tracking-tight text-stone-800">최고 관리자 콘솔</h1>
                            <span class="px-2 py-0.5 text-[10px] font-bold bg-stone-200 text-stone-600 rounded">마스터</span>
                        </div>
                        <p class="text-xs text-stone-400 mt-0.5">환영합니다! 오늘 하루의 매장 통계를 한눈에 모니터링하세요.</p>
                    </div>
                </div>
                <div class="flex items-center gap-3 w-full sm:w-auto">
                    <a href="<%= request.getContextPath() %>/client/welcome.jsp" 
                       class="flex-1 sm:flex-initial text-center px-4 py-2.5 border border-stone-200 text-stone-600 bg-white hover:bg-stone-50 text-xs font-bold rounded-xl transition shadow-sm">
                        &#128062; 구매자 쇼핑몰 바로가기
                    </a>
                    <a href="./addSnack.jsp" 
                       class="flex-1 sm:flex-initial text-center px-4 py-2.5 bg-brand-primary hover:bg-brand-primaryHover text-white text-xs font-bold rounded-xl shadow-sm transition">
                        + 신규 상품 등록
                    </a>
                </div>
            </div>

            <!-- 1. Top Summary Cards (4-column Grid Layout with hover lifts) -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                <!-- Card 1: Today Sales -->
                <div class="bg-white p-6 rounded-2xl border border-stone-200/60 shadow-sm hover:shadow-md hover:-translate-y-1 transition-all duration-300 flex flex-col justify-between h-32">
                    <div class="flex items-center justify-between">
                        <span class="text-[10px] font-bold uppercase tracking-wider text-stone-400">오늘의 총 매출액</span>
                        <span class="text-lg">💰</span>
                    </div>
                    <div class="flex items-baseline gap-2 mt-4">
                        <span class="text-2xl font-bold text-stone-800"><%= String.format("%,d", todaySalesSum) %>원</span>
                        <span class="text-[10px] text-emerald-600 font-bold">누적기준</span>
                    </div>
                </div>
                
                <!-- Card 2: New Orders -->
                <div class="bg-white p-6 rounded-2xl border border-stone-200/60 shadow-sm hover:shadow-md hover:-translate-y-1 transition-all duration-300 flex flex-col justify-between h-32">
                    <div class="flex items-center justify-between">
                        <span class="text-[10px] font-bold uppercase tracking-wider text-stone-400">신규 주문 건수</span>
                        <span class="text-lg">📦</span>
                    </div>
                    <div class="flex items-baseline gap-2 mt-4">
                        <span class="text-2xl font-bold text-stone-800"><%= newOrdersCount %>건</span>
                        <span class="text-[10px] text-emerald-600 font-bold">결제 완료 대기</span>
                    </div>
                </div>

                <!-- Card 3: Pending Deliveries -->
                <div class="bg-white p-6 rounded-2xl border border-stone-200/60 shadow-sm hover:shadow-md hover:-translate-y-1 transition-all duration-300 flex flex-col justify-between h-32">
                    <div class="flex items-center justify-between">
                        <span class="text-[10px] font-bold uppercase tracking-wider text-stone-400">배송 준비 중</span>
                        <span class="text-lg">🚚</span>
                    </div>
                    <div class="flex items-baseline gap-2 mt-4">
                        <span class="text-2xl font-bold text-stone-800"><%= pendingDeliveryCount %>건</span>
                        <span class="text-[10px] text-amber-500 font-bold">패키징 대기</span>
                    </div>
                </div>

                <!-- Card 4: Low Stock Warnings -->
                <div class="bg-white p-6 rounded-2xl border border-stone-200/60 shadow-sm hover:shadow-md hover:-translate-y-1 transition-all duration-300 flex flex-col justify-between h-32">
                    <div class="flex items-center justify-between">
                        <span class="text-[10px] font-bold uppercase tracking-wider text-stone-400">품절 임박 상품</span>
                        <span class="text-lg">⚠️</span>
                    </div>
                    <div class="flex items-baseline gap-2 mt-4">
                        <span class="text-2xl font-bold text-red-500"><%= lowStockCount %>건</span>
                        <span class="text-[10px] text-red-400 font-medium">(재고 10개 미만)</span>
                    </div>
                </div>
            </div>

            <!-- 2. Main Content Area (2-column Layout: Left-Recent Orders, Right-Inquiries/Reviews) -->
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-8">
                
                <!-- Left Column: Recent Orders Summary (Width 7/12) -->
                <div class="lg:col-span-7 bg-white rounded-3xl border border-stone-200/60 shadow-sm overflow-hidden flex flex-col justify-between">
                    <div>
                        <div class="px-6 py-5 border-b border-stone-100 flex items-center justify-between bg-stone-50/50">
                            <h3 class="font-bold text-stone-800 text-sm">최근 접수 주문 목록</h3>
                            <span class="inline-flex items-center rounded-full bg-blue-50 px-2 py-0.5 text-[9px] font-semibold text-blue-700 ring-1 ring-inset ring-blue-700/10">
                                실시간 동적 연동
                            </span>
                        </div>
                        
                        <div class="overflow-x-auto">
                            <table class="w-full text-left text-xs text-stone-600 divide-y divide-stone-100">
                                <thead class="bg-stone-50/20 text-[10px] font-bold uppercase text-stone-400">
                                    <tr>
                                        <th scope="col" class="px-6 py-4">주문번호</th>
                                        <th scope="col" class="px-6 py-4">주문자</th>
                                        <th scope="col" class="px-6 py-4">상품 정보</th>
                                        <th scope="col" class="px-6 py-4 text-right">금액</th>
                                        <th scope="col" class="px-6 py-4 text-center">상태</th>
                                    </tr>
                                </thead>
                                <tbody class="divide-y divide-stone-100">
                                    <%
                                        // Display up to 3 recent orders from dynamic repository list
                                        int displayCount = Math.min(orderList.size(), 3);
                                        if (displayCount == 0) {
                                    %>
                                        <tr>
                                            <td colspan="5" class="py-10 text-center text-stone-400">접수된 주문이 없습니다.</td>
                                        </tr>
                                    <%
                                        } else {
                                            for (int i = 0; i < displayCount; i++) {
                                                Order order = orderList.get(i);
                                    %>
                                    <tr class="hover:bg-stone-50/40 transition">
                                        <td class="px-6 py-4 font-mono font-semibold text-stone-800"><%= order.getOrderId() %></td>
                                        <td class="px-6 py-4"><%= order.getCustomerName() %></td>
                                        <td class="px-6 py-4 font-medium text-stone-700"><%= order.getSnackName() %></td>
                                        <td class="px-6 py-4 text-right font-semibold text-stone-800"><%= String.format("%,d", order.getTotalPrice()) %>원</td>
                                        <td class="px-6 py-4 text-center">
                                            <span class="inline-block px-2.5 py-0.5 rounded-md text-[10px] font-semibold 
                                                <%= "결제완료".equals(order.getStatus()) ? "bg-emerald-50 text-emerald-700 border border-emerald-200/50" :
                                                    "배송준비중".equals(order.getStatus()) ? "bg-stone-100 text-stone-700 border border-stone-200/30" :
                                                    "배송중".equals(order.getStatus()) ? "bg-amber-50 text-amber-700 border border-amber-200/50" :
                                                    "bg-blue-50 text-blue-700 border border-blue-200/50" %>">
                                                <%= order.getStatus() %>
                                            </span>
                                        </td>
                                    </tr>
                                    <%
                                            }
                                        }
                                    %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="px-6 py-4 bg-stone-50 border-t border-stone-100 text-right">
                        <a href="./manageOrders.jsp" class="text-xs text-brand-primary font-bold hover:underline">주문 관리 대장 바로가기 →</a>
                    </div>
                </div>

                <!-- Right Column: Inquiries/Reviews Log Feed (Width 5/12) -->
                <div class="lg:col-span-5 bg-white rounded-3xl border border-stone-200/60 shadow-sm overflow-hidden flex flex-col justify-between">
                    <div>
                        <div class="px-6 py-5 border-b border-stone-100 bg-stone-50/50">
                            <h3 class="font-bold text-stone-800 text-sm">실시간 고객 문의 & 후기</h3>
                        </div>
                        
                        <!-- List Feed Container -->
                        <div class="p-6 space-y-5 divide-y divide-stone-100">
                            
                            <!-- Feed Item 1 -->
                            <div class="flex gap-4 pt-4 first:pt-0">
                                <div class="h-8 w-8 rounded-full bg-brand-primary/10 flex items-center justify-center shrink-0 text-xs font-bold text-brand-primary">
                                    김
                                </div>
                                <div class="space-y-1">
                                    <div class="flex items-center gap-2">
                                        <span class="text-xs font-bold text-stone-800">김미선</span>
                                        <span class="px-1.5 py-0.5 text-[9px] bg-amber-50 text-amber-700 rounded border border-amber-100">후기</span>
                                        <span class="text-[9px] text-stone-400">10분 전</span>
                                    </div>
                                    <p class="text-xs text-stone-700 font-semibold line-clamp-1">황태 비스킷 진짜 잘 먹네요!</p>
                                    <p class="text-[10px] text-stone-500 line-clamp-2">저번에도 샀는데 기호성이 최고예요. 알레르기 걱정 없어서 집사도 만족해요.</p>
                                </div>
                            </div>

                            <!-- Feed Item 2 -->
                            <div class="flex gap-4 pt-4">
                                <div class="h-8 w-8 rounded-full bg-brand-sage/10 flex items-center justify-center shrink-0 text-xs font-bold text-brand-sage">
                                    이
                                </div>
                                <div class="space-y-1">
                                    <div class="flex items-center gap-2">
                                        <span class="text-xs font-bold text-stone-800">이우성</span>
                                        <span class="px-1.5 py-0.5 text-[9px] bg-red-50 text-red-700 rounded border border-red-100">문의</span>
                                        <span class="text-[9px] text-stone-400">45분 전</span>
                                    </div>
                                    <p class="text-xs text-stone-700 font-semibold line-clamp-1">오리안심 육포 재입고 일정 문의</p>
                                    <p class="text-[10px] text-stone-500 line-clamp-2">품절 임박으로 나오는데 오늘 주문하면 내일 바로 출발 가능한가요?</p>
                                </div>
                            </div>

                            <!-- Feed Item 3 -->
                            <div class="flex gap-4 pt-4">
                                <div class="h-8 w-8 rounded-full bg-brand-primary/10 flex items-center justify-center shrink-0 text-xs font-bold text-brand-primary">
                                    박
                                </div>
                                <div class="space-y-1">
                                    <div class="flex items-center gap-2">
                                        <span class="text-xs font-bold text-stone-800">박하윤</span>
                                        <span class="px-1.5 py-0.5 text-[9px] bg-amber-50 text-amber-700 rounded border border-amber-100">후기</span>
                                        <span class="text-[9px] text-stone-400">1시간 전</span>
                                    </div>
                                    <p class="text-xs text-stone-700 font-semibold line-clamp-1">연어 져키 냄새도 고소하고 훌륭해요</p>
                                    <p class="text-[10px] text-stone-500 line-clamp-2">동결건조 연어는 먹여봤는데 수제 져키는 더 좋아하네요. 포장도 꼼꼼해요.</p>
                                </div>
                            </div>

                        </div>
                    </div>
                    <div class="px-6 py-4 bg-stone-50 border-t border-stone-100 text-right">
                        <a href="#" onclick="alert('고객 소통 통합 대시보드는 데모에서 연동 준비 중입니다.');" class="text-xs text-brand-primary font-bold hover:underline">고객 피드백 전체 조회 →</a>
                    </div>
                </div>

            </div>

            <!-- 3. Bottom Expanded Content: Product Inventory Table (With Delete/View Links) -->
            <div class="bg-white rounded-3xl border border-stone-200/60 shadow-sm overflow-hidden">
                <div class="px-6 py-5 border-b border-stone-100 flex items-center justify-between bg-stone-50/50">
                    <div>
                        <h3 class="font-bold text-stone-800 text-sm">전체 상품 인벤토리 관리</h3>
                        <p class="text-[10px] text-stone-400 mt-0.5">매장에 정식 등록되어 유통 중인 간식 품목들입니다.</p>
                    </div>
                    <span class="text-xs text-stone-500 font-semibold">총 <%= snacksList.size() %>개 품목</span>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs text-stone-600 divide-y divide-stone-100">
                        <thead class="bg-stone-50 text-[10px] font-bold uppercase text-stone-400">
                            <tr>
                                <th scope="col" class="px-6 py-4">상품코드</th>
                                <th scope="col" class="px-6 py-4">간식 이름</th>
                                <th scope="col" class="px-6 py-4">카테고리</th>
                                <th scope="col" class="px-6 py-4 text-right">판매가</th>
                                <th scope="col" class="px-6 py-4 text-right">용량</th>
                                <th scope="col" class="px-6 py-4 text-right">재고수</th>
                                <th scope="col" class="px-6 py-4"><span class="sr-only">작업</span></th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-stone-100">
                            <% for (Snack snack : snacksList) { %>
                            <tr class="hover:bg-stone-50/30 transition-colors">
                                <td class="px-6 py-4 font-mono font-semibold text-stone-700"><%= snack.getSnackId() %></td>
                                <td class="px-6 py-4 font-medium text-stone-900"><%= snack.getName() %></td>
                                <td class="px-6 py-4">
                                    <span class="px-2.5 py-0.5 text-[9px] font-bold bg-stone-100 rounded text-stone-600">
                                        <%= snack.getCategory() %>
                                    </span>
                                </td>
                                <td class="px-6 py-4 text-right font-semibold text-stone-900"><%= String.format("%,d", snack.getUnitPrice()) %>원</td>
                                <td class="px-6 py-4 text-right"><%= snack.getWeight() %>g</td>
                                <td class="px-6 py-4 text-right">
                                    <span class="font-bold <%= snack.getUnitsInStock() < 10 ? "text-red-500" : "text-stone-700" %>">
                                        <%= snack.getUnitsInStock() %>개
                                    </span>
                                </td>
                                <td class="px-6 py-4 text-right space-x-3">
                                    <button type="button" onclick="openEditModal('<%= snack.getSnackId() %>')"
                                            class="text-xs font-bold text-brand-primary hover:underline cursor-pointer">상세정보</button>
                                    <a href="<%= request.getContextPath() %>/client/snack.jsp?id=<%= snack.getSnackId() %>" 
                                       target="_blank"
                                       class="text-xs font-bold text-stone-400 hover:underline">미리보기</a>
                                    <a href="./deleteSnack.jsp?id=<%= snack.getSnackId() %>" 
                                       onclick="return confirm('정말 이 수제 간식 상품을 매장에서 삭제하시겠습니까?');"
                                       class="text-xs font-bold text-red-500 hover:text-red-700 hover:underline">삭제</a>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

            </div>

        </div>
    </div>

    <!-- Edit Snack Modal -->
    <div id="editModal" class="fixed inset-0 z-50 hidden overflow-y-auto" aria-labelledby="modal-title" role="dialog" aria-modal="true">
        <!-- Backdrop -->
        <div class="flex min-h-screen items-end justify-center px-4 pt-4 pb-20 text-center sm:block sm:p-0">
            <div class="fixed inset-0 bg-stone-500/75 backdrop-blur-sm transition-opacity" onclick="closeEditModal()"></div>

            <!-- This element is to trick the browser into centering the modal contents. -->
            <span class="hidden sm:inline-block sm:h-screen sm:align-middle" aria-hidden="true">&#8203;</span>

            <!-- Modal panel -->
            <div class="relative inline-block transform overflow-hidden rounded-3xl bg-white text-left align-middle shadow-2xl transition-all sm:my-8 sm:w-full sm:max-w-lg border border-stone-200">
                <!-- Modal Header -->
                <div class="bg-stone-50 px-6 py-5 border-b border-stone-100 flex items-center justify-between">
                    <div>
                        <h3 class="text-base font-bold text-stone-800" id="modal-title">간식 상세 수정</h3>
                        <p class="text-[10px] text-stone-400 mt-0.5">선택된 수제 간식 제품의 정보를 수정합니다.</p>
                    </div>
                    <button type="button" onclick="closeEditModal()" class="text-stone-400 hover:text-stone-600 focus:outline-none text-lg p-1">
                        &times;
                    </button>
                </div>

                <!-- Modal Body (Form) -->
                <form id="editSnackForm" onsubmit="submitEditForm(event)">
                    <div class="bg-white px-6 py-6 space-y-5">
                        
                        <!-- Snack ID (Readonly) -->
                        <div class="space-y-1">
                            <label for="editSnackId" class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider">상품 코드 (ID)</label>
                            <input type="text" id="editSnackId" name="snackId" readonly
                                   class="w-full rounded-xl border border-stone-200 bg-stone-50 px-4 py-2.5 text-xs text-stone-400 font-mono focus:outline-none cursor-not-allowed">
                        </div>

                        <!-- Snack Name -->
                        <div class="space-y-1">
                            <label for="editName" class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider">상품명</label>
                            <input type="text" id="editName" name="name" required
                                   class="w-full rounded-xl border border-stone-200 bg-white px-4 py-2.5 text-xs text-stone-800 focus:border-brand-primary focus:ring-1 focus:ring-brand-primary focus:outline-none transition">
                        </div>

                        <!-- Category -->
                        <div class="space-y-1">
                            <label for="editCategory" class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider">카테고리</label>
                            <select id="editCategory" name="category" required
                                    class="w-full rounded-xl border border-stone-200 bg-white px-4 py-2.5 text-xs text-stone-800 focus:border-brand-primary focus:ring-1 focus:ring-brand-primary focus:outline-none transition">
                                <option value="동결건조">동결건조</option>
                                <option value="자연식">자연식</option>
                                <option value="수제껌">수제껌</option>
                                <option value="베이커리">베이커리</option>
                            </select>
                        </div>

                        <!-- Row: Price and Stock -->
                        <div class="grid grid-cols-2 gap-4">
                            <!-- Price -->
                            <div class="space-y-1">
                                <label for="editUnitPrice" class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider">판매 가격 (원)</label>
                                <input type="number" id="editUnitPrice" name="unitPrice" required min="0"
                                       class="w-full rounded-xl border border-stone-200 bg-white px-4 py-2.5 text-xs text-stone-800 focus:border-brand-primary focus:ring-1 focus:ring-brand-primary focus:outline-none transition">
                            </div>

                            <!-- Stock -->
                            <div class="space-y-1">
                                <label for="editUnitsInStock" class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider">현재 재고량 (개)</label>
                                <input type="number" id="editUnitsInStock" name="unitsInStock" required min="0"
                                       class="w-full rounded-xl border border-stone-200 bg-white px-4 py-2.5 text-xs text-stone-800 focus:border-brand-primary focus:ring-1 focus:ring-brand-primary focus:outline-none transition">
                            </div>
                        </div>

                        <!-- Exposure Status / Condition -->
                        <div class="space-y-2">
                            <span class="block text-[11px] font-bold text-stone-500 uppercase tracking-wider">상품 노출 상태</span>
                            <div class="flex items-center gap-6 pt-1">
                                <label class="flex items-center gap-2 cursor-pointer text-xs text-stone-700">
                                    <input type="radio" name="condition" value="판매중" id="statusActive"
                                           class="h-4 w-4 border-stone-300 text-brand-primary focus:ring-brand-primary cursor-pointer">
                                    <span>판매중</span>
                                </label>
                                <label class="flex items-center gap-2 cursor-pointer text-xs text-stone-700">
                                    <input type="radio" name="condition" value="품절" id="statusSoldOut"
                                           class="h-4 w-4 border-stone-300 text-brand-primary focus:ring-brand-primary cursor-pointer">
                                    <span>품절</span>
                                </label>
                                <label class="flex items-center gap-2 cursor-pointer text-xs text-stone-700">
                                    <input type="radio" name="condition" value="숨김" id="statusHidden"
                                           class="h-4 w-4 border-stone-300 text-brand-primary focus:ring-brand-primary cursor-pointer">
                                    <span>숨김</span>
                                </label>
                            </div>
                        </div>

                    </div>

                    <!-- Modal Footer -->
                    <div class="bg-stone-50 px-6 py-4 border-t border-stone-100 flex items-center justify-end gap-3">
                        <button type="button" onclick="closeEditModal()"
                                class="px-4 py-2 border border-stone-200 text-stone-600 bg-white hover:bg-stone-100 text-xs font-bold rounded-xl transition shadow-sm">
                            취소
                        </button>
                        <button type="submit"
                                class="px-4 py-2 bg-brand-primary hover:bg-brand-primaryHover text-white text-xs font-bold rounded-xl shadow-sm transition">
                            수정 완료
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        function openEditModal(snackId) {
            // Fetch snack details from backend
            fetch('<%= request.getContextPath() %>/admin/getSnack?id=' + encodeURIComponent(snackId))
                .then(response => {
                    if (!response.ok) {
                        throw new Error('상품 정보를 가져오지 못했습니다.');
                    }
                    return response.json();
                })
                .then(data => {
                    // Bind data to inputs
                    document.getElementById('editSnackId').value = data.snackId;
                    document.getElementById('editName').value = data.name;
                    document.getElementById('editCategory').value = data.category;
                    document.getElementById('editUnitPrice').value = data.unitPrice;
                    document.getElementById('editUnitsInStock').value = data.unitsInStock;
                    
                    // Bind radio status
                    const condition = data.condition || '판매중';
                    if (condition === '판매중') {
                        document.getElementById('statusActive').checked = true;
                    } else if (condition === '품절') {
                        document.getElementById('statusSoldOut').checked = true;
                    } else if (condition === '숨김') {
                        document.getElementById('statusHidden').checked = true;
                    }
                    
                    // Show modal
                    const modal = document.getElementById('editModal');
                    modal.classList.remove('hidden');
                    document.body.style.overflow = 'hidden'; // prevent background scrolling
                })
                .catch(err => {
                    alert('에러가 발생했습니다: ' + err.message);
                });
        }

        function closeEditModal() {
            const modal = document.getElementById('editModal');
            modal.classList.add('hidden');
            document.body.style.overflow = ''; // restore background scrolling
        }

        function submitEditForm(event) {
            event.preventDefault();
            
            const snackId = document.getElementById('editSnackId').value;
            const name = document.getElementById('editName').value;
            const category = document.getElementById('editCategory').value;
            const unitPrice = parseInt(document.getElementById('editUnitPrice').value, 10);
            const unitsInStock = parseInt(document.getElementById('editUnitsInStock').value, 10);
            
            // Get selected radio value
            const conditionRadios = document.getElementsByName('condition');
            let condition = '판매중';
            for (const radio of conditionRadios) {
                if (radio.checked) {
                    condition = radio.value;
                    break;
                }
            }
            
            const payload = {
                snackId: snackId,
                name: name,
                category: category,
                unitPrice: unitPrice,
                unitsInStock: unitsInStock,
                condition: condition
            };
            
            fetch('<%= request.getContextPath() %>/admin/updateSnack', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8'
                },
                body: JSON.stringify(payload)
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    closeEditModal();
                    location.reload(); // Reload dashboard table to reflect changes
                } else {
                    alert('수정에 실패했습니다: ' + (data.error || '알 수 없는 오류'));
                }
            })
            .catch(err => {
                alert('네트워크 통신 중 오류가 발생했습니다: ' + err.message);
            });
        }
    </script>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
