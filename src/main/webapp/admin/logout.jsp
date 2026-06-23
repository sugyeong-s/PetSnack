<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%
    // Demote or clear admin privileges
    session.setAttribute("userRole", "USER");
    
    // Redirect to buyer shopping mall homepage
    response.sendRedirect(request.getContextPath() + "/client/welcome.jsp");
%>
