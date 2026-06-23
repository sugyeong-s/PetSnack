<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="dto.Snack"%>
<%@ page import="dao.SnackRepository"%>

<%
    String id = request.getParameter("id");
    if (id == null || id.trim().equals("")) {
        response.sendRedirect("./snacks.jsp");
        return;
    }

    // Retrieve selected quantity from request parameters
    String quantityParam = request.getParameter("quantity");
    int qtyToAdd = (quantityParam == null || quantityParam.trim().isEmpty()) ? 1 : Integer.parseInt(quantityParam);

    SnackRepository dao = SnackRepository.getInstance();
    Snack snack = dao.getSnackById(id);
    if (snack == null) {
        response.sendRedirect("./snacks.jsp");
        return;
    }

    ArrayList<Snack> list = (ArrayList<Snack>) session.getAttribute("cartlist");
    if (list == null) {
        list = new ArrayList<Snack>();
        session.setAttribute("cartlist", list);
    }

    int cnt = 0;
    for (int i = 0; i < list.size(); i++) {
        Snack item = list.get(i);
        if (item.getSnackId().equals(id)) {
            cnt++;
            // Increment existing quantity by requested amount
            int orderQuantity = item.getQuantity() + qtyToAdd;
            item.setQuantity(orderQuantity);
        }
    }

    if (cnt == 0) {
        // Create a copy of the snack to store in the cart session with the chosen quantity
        Snack cartItem = new Snack(snack.getSnackId(), snack.getName(), snack.getUnitPrice());
        cartItem.setBrand(snack.getBrand());
        cartItem.setCategory(snack.getCategory());
        cartItem.setWeight(snack.getWeight());
        cartItem.setFilename(snack.getFilename());
        cartItem.setQuantity(qtyToAdd);
        list.add(cartItem);
    }

    response.sendRedirect("./snack.jsp?id=" + id);
%>
