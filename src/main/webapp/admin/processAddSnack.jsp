<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="dto.Snack"%>
<%@ page import="dao.SnackRepository"%>
<%@ page import="java.util.*"%>
<%@ page import="com.oreilly.servlet.*"%>
<%@ page import="com.oreilly.servlet.multipart.*"%>

<%
    request.setCharacterEncoding("UTF-8");

    // Dynamic resolution of images directory inside webapp context
    String realFolder = request.getServletContext().getRealPath("/resources/images");
    
    // Fallback if context real path is null or unresolved (e.g. running unexploded war)
    // Using safe forward slashes to avoid backslash escape sequence compilation errors in Java
    if (realFolder == null) {
        realFolder = "C:/JAVA_Project/PetSnack/src/main/webapp/resources/images";
    }
    
    // Create folder if it doesn't exist
    java.io.File uploadDir = new java.io.File(realFolder);
    if (!uploadDir.exists()) {
        uploadDir.mkdirs();
    }

    int maxSize = 5 * 1024 * 1024;
    String encType = "utf-8";

    MultipartRequest multi = new MultipartRequest(request, realFolder, maxSize, encType, new DefaultFileRenamePolicy());

    String snackId = multi.getParameter("snackId");
    String name = multi.getParameter("name");
    String unitPrice = multi.getParameter("unitPrice");
    String manufacturer = multi.getParameter("manufacturer");
    String brand = multi.getParameter("brand");
    String category = multi.getParameter("category");
    String weight = multi.getParameter("weight");
    String ingredients = multi.getParameter("ingredients");
    String allergyInfo = multi.getParameter("allergyInfo");
    String description = multi.getParameter("description");
    String unitsInStock = multi.getParameter("unitsInStock");
    String condition = multi.getParameter("condition");

    int price = (unitPrice == null || unitPrice.isEmpty()) ? 0 : Integer.parseInt(unitPrice);
    long stock = (unitsInStock == null || unitsInStock.isEmpty()) ? 0 : Long.parseLong(unitsInStock);
    int weightVal = (weight == null || weight.isEmpty()) ? 0 : Integer.parseInt(weight);

    Enumeration<?> files = multi.getFileNames();
    String fileName = null;
    if (files.hasMoreElements()) {
        String fname = (String) files.nextElement();
        fileName = multi.getFilesystemName(fname);
    }

    SnackRepository dao = SnackRepository.getInstance();
    Snack newSnack = new Snack(snackId, name, price);
    newSnack.setManufacturer(manufacturer);
    newSnack.setBrand(brand);
    newSnack.setCategory(category);
    newSnack.setWeight(weightVal);
    newSnack.setIngredients(ingredients);
    newSnack.setAllergyInfo(allergyInfo);
    newSnack.setDescription(description);
    newSnack.setUnitsInStock(stock);
    newSnack.setCondition(condition);
    
    if (fileName != null) {
        newSnack.setFilename(fileName);
    } else {
        newSnack.setFilename("placeholder.jpg");
    }
    
    newSnack.setManufactureDate(new java.text.SimpleDateFormat("yyyy/MM/dd").format(new java.util.Date()));

    dao.addSnack(newSnack);
    
    // Redirect to Admin inventory dashboard upon success
    response.sendRedirect("./dashboard.jsp");
%>
