<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    // Security Guard: Check ADMIN role
    String userRole = (String) session.getAttribute("userRole");
    if (!"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }

    String lang = request.getParameter("language");
    if (lang == null || lang.trim().isEmpty()) {
        lang = "ko"; // Default language
    }
    boolean isKo = "ko".equals(lang);
%>
<!DOCTYPE html>
<html lang="<%= lang %>">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 새 수제 간식 등록</title>
    <script type="text/javascript" src="../resources/js/validation.js"></script>
</head>
<body class="bg-stone-50 text-stone-900 min-h-screen flex flex-col justify-between">

<fmt:setLocale value='<%= lang %>'/>
<fmt:bundle basename="com.bundle.message" >

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-4xl px-4 py-12 sm:px-6 lg:px-8 space-y-8">
            
            <!-- Headline / Language Toggler -->
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-end border-b border-stone-200 pb-6 gap-4">
                <div>
                    <h1 class="text-2xl font-bold tracking-tight text-stone-800">
                        <fmt:message key="title" />
                    </h1>
                    <p class="text-sm text-stone-500 mt-1">
                        <%= isKo ? "프리미엄 펫간식 신규 상품을 매장에 추가합니다." : "Add a premium new pet snack product to the store." %>
                    </p>
                </div>
                <div class="flex items-center gap-2 text-xs font-semibold text-stone-400 bg-white px-3 py-1.5 rounded-xl border border-stone-200 shadow-sm">
                    <a href="?language=ko" class="<%= isKo ? "text-brand-primary font-bold" : "hover:text-stone-600" %>">Korean</a>
                    <span>|</span>
                    <a href="?language=en" class="<%= !isKo ? "text-brand-primary font-bold" : "hover:text-stone-600" %>">English</a>
                </div>
            </div>

            <!-- Form Card -->
            <div class="bg-white rounded-3xl p-6 sm:p-10 border border-stone-200/60 shadow-sm">
                <form name="newSnack" action="./addSnackProcess" method="post" enctype="multipart/form-data" class="space-y-6">
                    
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
                        <!-- Snack ID -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="snackId" /> *</label>
                            <input type="text" name="snackId" id="snackId" placeholder="예: S2026" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>
                        
                        <!-- Snack Name -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="name" /> *</label>
                            <input type="text" name="name" id="name" placeholder="예: 무항생제 오리안심포" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-6">
                        <!-- Unit Price -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="unitPrice" /> *</label>
                            <input type="text" name="unitPrice" id="unitPrice" placeholder="예: 9800" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>

                        <!-- Brand -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="brand" /></label>
                            <input type="text" name="brand" placeholder="예: Handmade" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>

                        <!-- Category -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="category" /></label>
                            <select name="category" 
                                    class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm bg-white focus:outline-none focus:ring-1 focus:ring-brand-primary">
                                <option><%= isKo ? "동결건조" : "Freeze-dried" %></option>
                                <option><%= isKo ? "수제껌" : "Handmade Chew" %></option>
                                <option><%= isKo ? "베이커리" : "Bakery" %></option>
                                <option><%= isKo ? "자연식" : "Natural Diet" %></option>
                            </select>
                        </div>
                    </div>

                    <!-- New Fields: Ingredients & Allergy Info & Weight -->
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-6">
                        <!-- Weight -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5">
                                <%= isKo ? "용량(g) *" : "Weight (g) *" %>
                            </label>
                            <input type="number" name="weight" id="weight" placeholder="예: 150" required
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>

                        <!-- Ingredients -->
                        <div class="sm:col-span-2">
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5">
                                <%= isKo ? "주요 성분" : "Key Ingredients" %>
                            </label>
                            <input type="text" name="ingredients" placeholder="예: 국내산 오리안심 100%" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
                        <!-- Manufacturer -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="manufacturer" /></label>
                            <input type="text" name="manufacturer" placeholder="예: 해피테일즈" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>

                        <!-- Allergy Warning -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5">
                                <%= isKo ? "알레르기 주의 정보" : "Allergy Warnings" %>
                            </label>
                            <input type="text" name="allergyInfo" placeholder="예: 가금류 알레르기 반려동물 주의" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>
                    </div>

                    <!-- Description -->
                    <div>
                        <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="description" /></label>
                        <textarea name="description" id="description" rows="3" placeholder="<%= isKo ? "맛있는 수제 간식의 매력을 설명해 주세요..." : "Describe the features of this delicious homemade treat..." %>" 
                                  class="w-full px-4 py-3 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary"></textarea>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
                        <!-- Units in Stock -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="unitsInStock" /> *</label>
                            <input type="text" name="unitsInStock" id="unitsInStock" placeholder="예: 100" 
                                   class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                        </div>

                        <!-- Condition (Radio buttons) -->
                        <div>
                            <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="condition" /></label>
                            <div class="flex items-center gap-6 mt-3">
                                <label class="flex items-center gap-2 text-sm text-stone-600 font-medium cursor-pointer">
                                    <input type="radio" name="condition" value="New" checked 
                                           class="h-4 w-4 border-stone-300 text-brand-primary focus:ring-brand-primary" />
                                    <fmt:message key="condition_New" />
                                </label>
                                <label class="flex items-center gap-2 text-sm text-stone-600 font-medium cursor-pointer">
                                    <input type="radio" name="condition" value="Old" 
                                           class="h-4 w-4 border-stone-300 text-brand-primary focus:ring-brand-primary" />
                                    <fmt:message key="condition_Old" />
                                </label>
                            </div>
                        </div>
                    </div>

                    <!-- Image File Upload -->
                    <div>
                        <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5"><fmt:message key="snackImage" /></label>
                        <div class="mt-1 flex justify-center px-6 pt-5 pb-6 border border-stone-200 border-dashed rounded-xl bg-stone-50 hover:bg-stone-100/50 transition">
                            <div class="space-y-1 text-center">
                                <svg class="mx-auto h-10 w-10 text-stone-400" stroke="currentColor" fill="none" viewBox="0 0 48 48">
                                    <path d="M28 8H12a4 4 0 00-4 4v20m32-12v8m0 0v8a4 4 0 01-4 4H12a4 4 0 01-4-4v-4m32-4l-3.172-3.172a4 4 0 00-5.656 0L28 28M8 32l9.172-9.172a4 4 0 015.656 0L28 28m0 0l4 4m4-24h8m-4-4v8m-12 4h.02" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" />
                                </svg>
                                <div class="flex text-xs text-stone-600 justify-center">
                                    <label class="relative cursor-pointer font-bold text-brand-primary hover:underline">
                                        <span><%= isKo ? "파일 선택" : "Choose file" %></span>
                                        <input type="file" name="snackImage" class="sr-only" />
                                    </label>
                                    <p class="pl-1"><%= isKo ? "또는 마우스로 끌어오기" : "or drag and drop" %></p>
                                </div>
                                <p class="text-[10px] text-stone-400">PNG, JPG up to 5MB</p>
                            </div>
                        </div>
                    </div>

                    <!-- Action buttons -->
                    <div class="flex justify-end gap-3 pt-4 border-t border-stone-100">
                        <a href="./dashboard.jsp" 
                           class="h-11 px-5 flex items-center justify-center border border-stone-200 text-stone-500 text-sm font-semibold rounded-xl hover:bg-stone-50 transition">
                            <%= isKo ? "취소" : "Cancel" %>
                        </a>
                        <button type="button" onclick="CheckAddSnack()" 
                                class="h-11 px-6 bg-brand-primary hover:bg-brand-primaryHover text-white text-sm font-semibold rounded-xl shadow-sm transition">
                            <fmt:message key="button" />
                        </button>
                    </div>

                </form>
            </div>
            
        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</fmt:bundle>
</body>
</html>
