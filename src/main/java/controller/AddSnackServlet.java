package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import dto.Snack;
import dao.SnackRepository;

@WebServlet("/admin/addSnackProcess")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 5,      // 5MB
    maxRequestSize = 1024 * 1024 * 25    // 25MB
)
public class AddSnackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 1. Retrieve text parameters
        String snackId = request.getParameter("snackId");
        String name = request.getParameter("name");
        String unitPriceStr = request.getParameter("unitPrice");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String ingredients = request.getParameter("ingredients");
        String allergyInfo = request.getParameter("allergyInfo");
        String weightStr = request.getParameter("weight");
        String brand = request.getParameter("brand");
        String manufacturer = request.getParameter("manufacturer");
        String unitsInStockStr = request.getParameter("unitsInStock");
        String condition = request.getParameter("condition");

        int unitPrice = (unitPriceStr == null || unitPriceStr.isEmpty()) ? 0 : Integer.parseInt(unitPriceStr);
        int weight = (weightStr == null || weightStr.isEmpty()) ? 0 : Integer.parseInt(weightStr);
        long unitsInStock = (unitsInStockStr == null || unitsInStockStr.isEmpty()) ? 0 : Long.parseLong(unitsInStockStr);

        // 2. Handle Part file upload
        Part filePart = request.getPart("snackImage");
        String fileName = null;
        if (filePart != null) {
            fileName = filePart.getSubmittedFileName();
        }

        // 3. Resolve upload directory
        String uploadPath = request.getServletContext().getRealPath("/resources/images");
        if (uploadPath == null) {
            uploadPath = "C:/JAVA_Project/PetSnack/src/main/webapp/resources/images";
        }
        
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // 4. Save file to disk
        if (fileName != null && !fileName.trim().isEmpty()) {
            filePart.write(uploadPath + File.separator + fileName);
        } else {
            fileName = "placeholder.jpg";
        }

        // 5. Populate Snack DTO
        Snack newSnack = new Snack(snackId, name, unitPrice);
        newSnack.setDescription(description);
        newSnack.setCategory(category);
        newSnack.setIngredients(ingredients);
        newSnack.setAllergyInfo(allergyInfo);
        newSnack.setWeight(weight);
        newSnack.setBrand(brand);
        newSnack.setManufacturer(manufacturer);
        newSnack.setUnitsInStock(unitsInStock);
        newSnack.setCondition(condition);
        newSnack.setFilename(fileName);
        newSnack.setManufactureDate(new java.text.SimpleDateFormat("yyyy/MM/dd").format(new java.util.Date()));

        // 6. Save in memory repository
        SnackRepository.getInstance().addSnack(newSnack);

        // 7. Redirect back to admin dashboard upon success
        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
    }
}
