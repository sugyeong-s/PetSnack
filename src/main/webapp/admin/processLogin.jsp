<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%
    request.setCharacterEncoding("UTF-8");

    String adminId = request.getParameter("adminId");
    String adminPassword = request.getParameter("adminPassword");

    // Check default credentials
    if ("admin".equals(adminId) && "admin123".equals(adminPassword)) {
        session.setAttribute("userRole", "ADMIN");
        response.sendRedirect("./dashboard.jsp");
    } else {
        response.sendRedirect("./login.jsp?error=true");
    }
%>
