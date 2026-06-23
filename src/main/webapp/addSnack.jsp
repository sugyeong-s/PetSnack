<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%
    String lang = request.getParameter("language");
    if (lang == null) {
        response.sendRedirect(request.getContextPath() + "/admin/addSnack.jsp");
    } else {
        response.sendRedirect(request.getContextPath() + "/admin/addSnack.jsp?language=" + lang);
    }
%>
