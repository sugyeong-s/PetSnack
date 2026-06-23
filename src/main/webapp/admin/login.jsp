<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <%@ include file="../layouts/header.jsp"%>
    <title>PetSnack - 관리자 로그인</title>
</head>
<body class="bg-brand-bg text-brand-charcoal min-h-screen flex flex-col justify-between">

    <div>
        <!-- Navigation -->
        <%@ include file="../layouts/menu.jsp"%>

        <div class="mx-auto max-w-md px-4 py-20">
            <div class="bg-white rounded-3xl p-8 sm:p-10 border border-brand-beige shadow-sm space-y-6">
                
                <!-- Logo & Heading -->
                <div class="text-center space-y-2">
                    <span class="text-3xl">&#128062;</span>
                    <h1 class="font-serif text-2xl font-bold tracking-tight text-brand-charcoal">관리자 콘솔 로그인</h1>
                    <p class="text-xs text-stone-400">PetSnack 쇼핑몰 관리 권한을 획득합니다.</p>
                </div>

                <%
                    String error = request.getParameter("error");
                    if ("true".equals(error)) {
                %>
                    <div class="bg-red-50 border border-red-200 text-red-600 rounded-xl p-3 text-xs text-center font-medium">
                        아이디 또는 비밀번호가 올바르지 않습니다.
                    </div>
                <%
                    }
                %>

                <!-- Login Form -->
                <form action="./processLogin.jsp" method="post" class="space-y-5">
                    <div>
                        <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5">관리자 ID</label>
                        <input type="text" name="adminId" required placeholder="admin" 
                               class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                    </div>

                    <div>
                        <label class="block text-xs font-bold uppercase text-stone-500 mb-1.5">비밀번호</label>
                        <input type="password" name="adminPassword" required placeholder="••••••••" 
                               class="w-full px-4 py-2.5 border border-stone-200 rounded-xl text-sm focus:outline-none focus:ring-1 focus:ring-brand-primary" />
                    </div>

                    <button type="submit" 
                            class="w-full h-11 bg-brand-primary hover:bg-brand-primaryHover text-white text-sm font-semibold rounded-xl shadow-sm transition mt-2">
                        로그인 실행
                    </button>
                </form>

                <!-- Help Notice -->
                <div class="text-center text-[10px] text-stone-400 leading-relaxed pt-2 border-t border-stone-100">
                    <p>데모 버전 관리자 기본 로그인 자격 증명:</p>
                    <p class="font-mono mt-0.5">ID: <span class="font-bold text-stone-600">admin</span> / PW: <span class="font-bold text-stone-600">admin123</span></p>
                </div>

            </div>
        </div>
    </div>

    <!-- Footer -->
    <%@ include file="../layouts/footer.jsp"%>

</body>
</html>
