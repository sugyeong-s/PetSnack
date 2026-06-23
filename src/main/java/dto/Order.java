package dto;

import java.io.Serializable;

public class Order implements Serializable {
    private static final long serialVersionUID = 1L;

    private String orderId;
    private String customerName;
    private String snackName;
    private int totalPrice;
    private String orderDate;
    private String status;           // 결제완료, 배송준비중, 배송중, 배송완료
    private String petType;          // 예: 강아지 (포메라니안)
    private String petAllergy;       // 예: 닭고기 알레르기 (대체 포장 요망)

    public Order() {}

    public Order(String orderId, String customerName, String snackName, int totalPrice, String orderDate, String status, String petType, String petAllergy) {
        this.orderId = orderId;
        this.customerName = customerName;
        this.snackName = snackName;
        this.totalPrice = totalPrice;
        this.orderDate = orderDate;
        this.status = status;
        this.petType = petType;
        this.petAllergy = petAllergy;
    }

    public String getOrderId() { return orderId; }
    public void setOrderId(String orderId) { this.orderId = orderId; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getSnackName() { return snackName; }
    public void setSnackName(String snackName) { this.snackName = snackName; }

    public int getTotalPrice() { return totalPrice; }
    public void setTotalPrice(int totalPrice) { this.totalPrice = totalPrice; }

    public String getOrderDate() { return orderDate; }
    public void setOrderDate(String orderDate) { this.orderDate = orderDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPetType() { return petType; }
    public void setPetType(String petType) { this.petType = petType; }

    public String getPetAllergy() { return petAllergy; }
    public void setPetAllergy(String petAllergy) { this.petAllergy = petAllergy; }
}
