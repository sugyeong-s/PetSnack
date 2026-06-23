<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Order"%>
<%@ page import="dao.OrderRepository"%>
<%
    // Security Guard: Check ADMIN role
    String userRole = (String) session.getAttribute("userRole");
    if (!"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }

    OrderRepository repository = OrderRepository.getInstance();

    // Handle Order Status Update request
    String action = request.getParameter("action");
    if ("updateStatus".equals(action)) {
        String orderId = request.getParameter("orderId");
        String status = request.getParameter("status");
        if (orderId != null && status != null) {
            repository.updateOrderStatus(orderId, status);
            response.sendRedirect("./manageOrders.jsp");
            return;
        }
    }

    ArrayList<Order> orderList = repository.getAllOrders();
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 주문 및 배송 관리</title>
</head>
<body class="bg-stone-50 text-stone-900 min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8 space-y-8">
            
            <!-- Header Section -->
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center border-b border-stone-200 pb-6 gap-4">
                <div>
                    <h1 class="text-2xl font-bold tracking-tight text-stone-800">주문 및 배송 관리</h1>
                    <p class="text-sm text-stone-500 mt-1">고객의 주문 상태를 관리하고 반려동물의 특이사항 및 알레르기를 파악하여 맞춤 패키징을 진행합니다.</p>
                </div>
                <div>
                    <a href="./dashboard.jsp" 
                       class="inline-flex items-center justify-center px-4 py-2 text-xs font-bold uppercase tracking-wider text-stone-600 bg-white border border-stone-200 rounded-xl hover:bg-stone-50 transition shadow-sm">
                        ← 대시보드 바로가기
                    </a>
                </div>
            </div>

            <!-- Warning Callout -->
            <div class="bg-amber-50 border border-amber-200 rounded-2xl p-5 flex gap-4 items-start">
                <span class="text-xl">⚠️</span>
                <div class="space-y-1">
                    <p class="text-xs font-bold text-amber-800 uppercase">포장 작업 시 주의 사항</p>
                    <p class="text-xs text-amber-700 leading-relaxed">
                        PetSnack은 프리미엄 수제 전문 펫샵입니다. 주문서 하단의 **반려동물 정보 및 알레르기 경고 문구**를 반드시 대조하여, 알레르기 유발 제품이 포함된 경우 사은품을 대체하거나 개별 포장 시 안전 실링 테이프를 정확히 부착해 주십시오.
                    </p>
                </div>
            </div>

            <!-- Orders Table Grid -->
            <div class="bg-white rounded-3xl border border-stone-200/60 shadow-sm overflow-hidden">
                <div class="px-6 py-5 border-b border-stone-100 bg-stone-50/50 flex justify-between items-center">
                    <h3 class="font-bold text-stone-800 text-sm">전체 접수된 주문대장</h3>
                    <span class="text-xs text-stone-400 font-semibold">총 <%= orderList.size() %>건 주문</span>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full text-left text-xs text-stone-600 divide-y divide-stone-100">
                        <thead class="bg-stone-50 text-[10px] font-bold uppercase text-stone-400">
                            <tr>
                                <th scope="col" class="px-6 py-4">주문 정보</th>
                                <th scope="col" class="px-6 py-4">고객 정보</th>
                                <th scope="col" class="px-6 py-4">반려동물 프로필 & 알레르기 경고</th>
                                <th scope="col" class="px-6 py-4 text-right">총 금액</th>
                                <th scope="col" class="px-6 py-4 text-center">배송 상태 관리</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-stone-100">
                            <%
                                for (Order order : orderList) {
                            %>
                            <tr class="hover:bg-stone-50/30 transition-colors">
                                <!-- Order Info -->
                                <td class="px-6 py-5">
                                    <p class="font-mono font-semibold text-stone-800 text-sm"><%= order.getOrderId() %></p>
                                    <p class="text-[10px] text-stone-400 mt-1">접수: <%= order.getOrderDate() %></p>
                                </td>
                                
                                <!-- Customer Info -->
                                <td class="px-6 py-5 space-y-1">
                                    <p class="font-bold text-stone-900"><%= order.getCustomerName() %></p>
                                    <p class="text-[10px] text-stone-400 font-medium line-clamp-1"><%= order.getSnackName() %></p>
                                </td>

                                <!-- Pet Profile & Allergy Info (Critical Badge display) -->
                                <td class="px-6 py-5 space-y-2 max-w-sm">
                                    <div class="flex items-center gap-2">
                                        <span class="inline-flex items-center gap-1 rounded bg-stone-100 px-2 py-0.5 text-[10px] font-bold text-stone-600 border border-stone-200">
                                            &#128062; <%= order.getPetType() %>
                                        </span>
                                    </div>
                                    
                                    <% if (order.getPetAllergy().contains("없음")) { %>
                                        <p class="text-[10px] text-stone-400 font-medium">특이사항 없음</p>
                                    <% } else { %>
                                        <div class="inline-block bg-red-50 border border-red-200/50 rounded-lg p-2">
                                            <p class="text-[9px] font-bold text-red-600 uppercase flex items-center gap-1">
                                                🚨 알레르기 유발 물질 포함 경고
                                            </p>
                                            <p class="text-[10px] text-red-700 font-semibold mt-0.5"><%= order.getPetAllergy() %></p>
                                        </div>
                                    <% } %>
                                </td>

                                <!-- Total Price -->
                                <td class="px-6 py-5 text-right font-bold text-stone-950 text-sm">
                                    <%= String.format("%,d", order.getTotalPrice()) %>원
                                </td>

                                <!-- Order Status Select & Change Form -->
                                <td class="px-6 py-5">
                                    <form action="./manageOrders.jsp" method="get" class="flex items-center justify-center gap-2">
                                        <input type="hidden" name="action" value="updateStatus" />
                                        <input type="hidden" name="orderId" value="<%= order.getOrderId() %>" />
                                        
                                        <div>
                                            <select name="status" 
                                                    class="px-2.5 py-1.5 border border-stone-200 rounded-xl text-xs bg-white focus:outline-none focus:ring-1 focus:ring-brand-primary font-semibold">
                                                <option value="결제완료" <%= "결제완료".equals(order.getStatus()) ? "selected" : "" %>>결제완료</option>
                                                <option value="배송준비중" <%= "배송준비중".equals(order.getStatus()) ? "selected" : "" %>>배송준비중</option>
                                                <option value="배송중" <%= "배송중".equals(order.getStatus()) ? "selected" : "" %>>배송중</option>
                                                <option value="배송완료" <%= "배송완료".equals(order.getStatus()) ? "selected" : "" %>>배송완료</option>
                                            </select>
                                        </div>
                                        
                                        <button type="submit" 
                                                class="px-3 py-1.5 bg-brand-primary hover:bg-brand-primaryHover text-white text-[10px] font-bold rounded-xl shadow-sm transition shrink-0">
                                            변경
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
