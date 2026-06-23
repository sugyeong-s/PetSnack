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

@WebServlet("/admin/updateSnack")
public class UpdateSnackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Read JSON raw request body
            StringBuilder sb = new StringBuilder();
            String line;
            try (java.io.BufferedReader reader = request.getReader()) {
                while ((line = reader.readLine()) != null) {
                    sb.append(line);
                }
            }
            String json = sb.toString();
            
            // Parse fields
            String snackId = getJsonValue(json, "snackId");
            String name = getJsonValue(json, "name");
            String category = getJsonValue(json, "category");
            String unitPriceStr = getJsonValue(json, "unitPrice");
            String unitsInStockStr = getJsonValue(json, "unitsInStock");
            String condition = getJsonValue(json, "condition");
            
            if (snackId == null || snackId.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"error\":\"Product ID is required\"}");
                return;
            }
            
            SnackRepository repo = SnackRepository.getInstance();
            Snack snack = repo.getSnackById(snackId);
            
            if (snack != null) {
                if (name != null) {
                    snack.setName(name);
                }
                if (category != null) {
                    snack.setCategory(category);
                }
                if (unitPriceStr != null) {
                    snack.setUnitPrice(Integer.parseInt(unitPriceStr.trim()));
                }
                if (unitsInStockStr != null) {
                    snack.setUnitsInStock(Long.parseLong(unitsInStockStr.trim()));
                }
                if (condition != null) {
                    snack.setCondition(condition);
                }
                
                out.print("{\"success\":true}");
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.print("{\"success\":false,\"error\":\"Product not found with ID: " + escapeJson(snackId) + "\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"success\":false,\"error\":\"" + escapeJson(e.getMessage()) + "\"}");
        }
    }
    
    private String getJsonValue(String json, String key) {
        if (json == null || key == null) return null;
        java.util.regex.Pattern pattern = java.util.regex.Pattern.compile(
            "\"" + key + "\"\\s*:\\s*(?:\"([^\"]*)\"|([\\d\\.-]+))"
        );
        java.util.regex.Matcher matcher = pattern.matcher(json);
        if (matcher.find()) {
            if (matcher.group(1) != null) {
                return matcher.group(1);
            } else if (matcher.group(2) != null) {
                return matcher.group(2);
            }
        }
        return null;
    }
    
    private String escapeJson(String input) {
        if (input == null) return "";
        return input.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r");
    }
}
