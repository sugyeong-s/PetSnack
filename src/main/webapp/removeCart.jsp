<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%
    String id = request.getParameter("id");
    response.sendRedirect(request.getContextPath() + "/client/removeCart.jsp?id=" + id);
%>
