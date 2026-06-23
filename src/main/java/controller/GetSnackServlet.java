package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.SnackRepository;
import dto.Snack;

@WebServlet("/admin/getSnack")
public class GetSnackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String snackId = request.getParameter("id");
        SnackRepository repo = SnackRepository.getInstance();
        Snack snack = repo.getSnackById(snackId);
        
        if (snack != null) {
            String condition = snack.getCondition();
            if (condition == null || condition.trim().isEmpty()) {
                condition = "판매중";
            }
            
            // Manual clean JSON formatting (to prevent dependency issues)
            StringBuilder json = new StringBuilder();
            json.append("{");
            json.append("\"snackId\":\"").append(escapeJson(snack.getSnackId())).append("\",");
            json.append("\"name\":\"").append(escapeJson(snack.getName())).append("\",");
            json.append("\"category\":\"").append(escapeJson(snack.getCategory())).append("\",");
            json.append("\"unitPrice\":").append(snack.getUnitPrice()).append(",");
            json.append("\"unitsInStock\":").append(snack.getUnitsInStock()).append(",");
            json.append("\"condition\":\"").append(escapeJson(condition)).append("\"");
            json.append("}");
            
            out.print(json.toString());
        } else {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            out.print("{\"error\":\"Product not found\"}");
        }
    }
    
    private String escapeJson(String input) {
        if (input == null) return "";
        return input.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\b", "\\b")
                    .replace("\f", "\\f")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }
}
