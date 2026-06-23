<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Snack"%>

<%
    String id = request.getParameter("id");
    if (id == null || id.trim().equals("")) {
        response.sendRedirect("./cart.jsp");
        return;
    }

    ArrayList<Snack> cartList = (ArrayList<Snack>) session.getAttribute("cartlist");
    if (cartList != null) {
        for (int i = 0; i < cartList.size(); i++) {
            Snack item = cartList.get(i);
            if (item.getSnackId().equals(id)) {
                cartList.remove(item);
                break;
            }
        }
    }

    response.sendRedirect("./cart.jsp");
%>
