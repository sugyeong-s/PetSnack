<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="dao.SnackRepository"%>
<%
    // Security Guard: Check ADMIN role
    String userRole = (String) session.getAttribute("userRole");
    if (!"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }

    String id = request.getParameter("id");
    if (id != null && !id.trim().isEmpty()) {
        SnackRepository repository = SnackRepository.getInstance();
        repository.deleteSnack(id);
    }

    // Redirect back to Admin Dashboard
    response.sendRedirect("./dashboard.jsp");
%>
