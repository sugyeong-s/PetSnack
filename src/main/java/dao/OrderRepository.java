package dao;

import java.util.ArrayList;
import dto.Order;

public class OrderRepository {
    private static OrderRepository instance = new OrderRepository();
    private ArrayList<Order> listOfOrders = new ArrayList<Order>();

    public static OrderRepository getInstance() {
        return instance;
    }

    private OrderRepository() {
        // Core mock order list with customer pet type & allergy warning parameters
        listOfOrders.add(new Order("ORD-202606A", "김하늘", "유기농 수제 닭안심 오븐 육포 외 1건", 18300, "2026/06/23", "배송중", "강아지 (토이푸들)", "닭고기 알레르기 있음 - 포장 시 안내 옐로우 스티커 부착 요망"));
        listOfOrders.add(new Order("ORD-202606B", "이태오", "청정 연어 & 고구마 큐브 바이트", 11500, "2026/06/23", "결제완료", "고양이 (러시안블루)", "곡물류 알레르기 - 사은품으로 비스킷 동봉 금지"));
        listOfOrders.add(new Order("ORD-202606C", "박수진", "황태 단호박 저알레르기 비스킷 외 2건", 34000, "2026/06/22", "배송준비중", "강아지 (포메라니안)", "유제품 알레르기 - 치즈 간식 접촉 차단 요망"));
        listOfOrders.add(new Order("ORD-202606D", "정민우", "덴탈 치즈 껌 3팩", 15000, "2026/06/22", "배송완료", "강아지 (웰시코기)", "특이사항 없음 (알레르기 없음)"));
        listOfOrders.add(new Order("ORD-202606E", "윤지아", "오븐베이크 소간 쿠키 2개", 9000, "2026/06/21", "배송준비중", "고양이 (샴)", "생선류 알레르기 - 육류 베이스 전용 제조 구역 포장"));
    }

    public ArrayList<Order> getAllOrders() {
        return listOfOrders;
    }

    public Order getOrderById(String orderId) {
        for (Order order : listOfOrders) {
            if (order.getOrderId().equals(orderId)) {
                return order;
            }
        }
        return null;
    }

    public void updateOrderStatus(String orderId, String newStatus) {
        Order order = getOrderById(orderId);
        if (order != null) {
            order.setStatus(newStatus);
        }
    }
}
