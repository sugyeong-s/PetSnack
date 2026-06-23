package dto;

import java.io.Serializable;

public class Snack implements Serializable {
    private static final long serialVersionUID = 1L;

    private String snackId;
    private String name;
    private int unitPrice;
    private String description;      // 상세 설명
    private String ingredients;      // 주요 성분 (Refactored from Author)
    private String allergyInfo;      // 알레르기 정보 (Refactored from Publisher)
    private String brand;
    private String category;         // 카테고리 (동결건조, 수제껌, 베이커리 등)
    private int weight;              // 용량(g) (Refactored from TotalPages)
    private String manufacturer;     // 제조사
    private long unitsInStock;       // 재고 수
    private String manufactureDate;  // 제조일자
    private String condition;        // 신규/유통기한임박 등 상태
    private String filename;         // 이미지 파일명
    private int quantity;            // 장바구니용 수량

    public Snack() { }

    public Snack(String snackId, String name, int unitPrice) {
        this.snackId = snackId;
        this.name = name;
        this.unitPrice = unitPrice;
    }

    public String getSnackId() { return snackId; }
    public void setSnackId(String snackId) { this.snackId = snackId; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public int getUnitPrice() { return unitPrice; }
    public void setUnitPrice(int unitPrice) { this.unitPrice = unitPrice; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getIngredients() { return ingredients; }
    public void setIngredients(String ingredients) { this.ingredients = ingredients; }
    
    public String getAllergyInfo() { return allergyInfo; }
    public void setAllergyInfo(String allergyInfo) { this.allergyInfo = allergyInfo; }
    
    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public int getWeight() { return weight; }
    public void setWeight(int weight) { this.weight = weight; }
    
    public String getManufacturer() { return manufacturer; }
    public void setManufacturer(String manufacturer) { this.manufacturer = manufacturer; }
    
    public long getUnitsInStock() { return unitsInStock; }
    public void setUnitsInStock(long unitsInStock) { this.unitsInStock = unitsInStock; }
    
    public String getManufactureDate() { return manufactureDate; }
    public void setManufactureDate(String manufactureDate) { this.manufactureDate = manufactureDate; }
    
    public String getCondition() { return condition; }
    public void setCondition(String condition) { this.condition = condition; }
    
    public String getFilename() { return filename; }
    public void setFilename(String filename) { this.filename = filename; }
    
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}
