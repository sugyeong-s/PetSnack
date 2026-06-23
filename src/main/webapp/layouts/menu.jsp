<%@ page pageEncoding="utf-8"%>
<%
    // Manage Role Session (USER or ADMIN)
    String menuUserRole = (String) session.getAttribute("userRole");
    if (menuUserRole == null) {
        menuUserRole = "USER"; // Default role
        session.setAttribute("userRole", menuUserRole);
    }

    String menuContextPath = request.getContextPath();
    boolean menuIsAdminPage = request.getRequestURI().contains("/admin/");
%>

<nav class="sticky top-0 z-50 border-b border-brand-beige bg-brand-bg/85 backdrop-blur-md">
  <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
    <div class="flex h-20 items-center justify-between">
      
      <!-- Brand Logo -->
      <div class="flex items-center">
        <a href="<%= menuContextPath %>/client/welcome.jsp" class="font-serif text-2xl font-bold tracking-tight text-brand-charcoal hover:opacity-90 transition">
          &#128062; Pet<span class="text-brand-primary">Snack</span>
        </a>
      </div>

      <!-- Core Links (Visible in Shop view, hidden in Admin view) -->
      <% if (!menuIsAdminPage) { %>
      <div class="hidden md:flex items-center space-x-8">
        <a href="<%= menuContextPath %>/client/snacks.jsp" class="text-sm font-medium text-brand-charcoal/80 hover:text-brand-primary transition-colors">모든 간식</a>
        <a href="<%= menuContextPath %>/client/brandStory.jsp" class="text-sm font-medium text-brand-charcoal/80 hover:text-brand-primary transition-colors">브랜드 스토리</a>
        <a href="<%= menuContextPath %>/client/reviews.jsp" class="text-sm font-medium text-brand-charcoal/80 hover:text-brand-primary transition-colors">솔직 후기</a>
        <a href="<%= menuContextPath %>/client/magazine.jsp" class="text-sm font-medium text-brand-charcoal/80 hover:text-brand-primary transition-colors">반려동물 매거진</a>
      </div>
      <% } else { %>
      <div class="hidden md:flex items-center space-x-8">
        <span class="text-sm font-bold text-brand-primary">관리자 모드 작업 중</span>
      </div>
      <% } %>

      <!-- Role-Based System Actions -->
      <div class="flex items-center space-x-4">
        
        <% if ("ADMIN".equals(menuUserRole)) { %>
          <!-- Admin Logged In: Show Logout and Console options -->
          <a href="<%= menuContextPath %>/admin/logout.jsp" 
             class="px-3.5 py-1.5 text-xs font-semibold rounded-full border border-red-200 text-red-500 bg-white hover:bg-red-50 transition shadow-sm">
            로그아웃
          </a>

          <% if (menuIsAdminPage) { %>
            <a href="<%= menuContextPath %>/client/welcome.jsp" 
               class="hidden sm:inline-flex items-center justify-center px-4 py-2 text-xs font-bold uppercase tracking-wider text-brand-primary bg-white border border-brand-primary rounded-md shadow-sm hover:bg-brand-beige/25 transition">
              구매자 쇼핑몰로 이동
            </a>
          <% } else { %>
            <a href="<%= menuContextPath %>/admin/dashboard.jsp" 
               class="hidden sm:inline-flex items-center justify-center px-4 py-2 text-xs font-bold uppercase tracking-wider text-white bg-brand-charcoal hover:bg-brand-charcoal/90 rounded-md shadow-sm transition">
              관리자 모드 전환
            </a>
          <% } %>
        <% } else { %>
          <!-- Normal User: Show Admin Login Option -->
          <a href="<%= menuContextPath %>/admin/login.jsp" 
             class="text-sm font-medium text-brand-charcoal/80 hover:text-brand-primary transition-colors mr-2">
            관리자 로그인
          </a>
        <% } %>

        <!-- Cart Display (Only shown in Shop view) -->
        <% if (!menuIsAdminPage) { %>
        <a href="<%= menuContextPath %>/client/cart.jsp" class="relative p-2 text-brand-charcoal hover:text-brand-primary transition-colors">
          <span class="text-xl">&#128722;</span>
          <%
              java.util.ArrayList<?> cartList = (java.util.ArrayList<?>) session.getAttribute("cartlist");
              int cartSize = (cartList != null) ? cartList.size() : 0;
              if (cartSize > 0) {
          %>
          <span class="absolute top-0 right-0 flex h-4 w-4 items-center justify-center rounded-full bg-brand-primary text-[10px] font-bold text-white">
            <%= cartSize %>
          </span>
          <% } %>
        </a>
        <% } %>

      </div>
    </div>
  </div>
</nav>
