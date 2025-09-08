<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:useBean id="cart" scope="session" class="fit.iuh.se.bai04.beans.CartBean" />
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🛒 Giỏ hàng - iPhone Store</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: shimmer 3s ease-in-out infinite;
        }
        
        @keyframes shimmer {
            0%, 100% { transform: translateX(-100%) translateY(-100%) rotate(30deg); }
            50% { transform: translateX(100%) translateY(100%) rotate(30deg); }
        }
        
        .header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }
        
        .header p {
            font-size: 1.2em;
            opacity: 0.9;
            position: relative;
            z-index: 1;
        }
        
        .nav-bar {
            background: #2c3e50;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .back-link {
            background: linear-gradient(45deg, #3498db, #2980b9);
            color: white;
            text-decoration: none;
            padding: 12px 25px;
            border-radius: 25px;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(52, 152, 219, 0.3);
        }
        
        .back-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(52, 152, 219, 0.4);
            background: linear-gradient(45deg, #2980b9, #1f4e79);
        }
        
        .cart-content {
            padding: 40px;
        }
        
        .empty-cart {
            text-align: center;
            padding: 60px;
            color: #7f8c8d;
        }
        
        .empty-cart-icon {
            font-size: 4em;
            margin-bottom: 20px;
            opacity: 0.5;
        }
        
        .empty-cart h2 {
            font-size: 1.8em;
            margin-bottom: 15px;
            color: #34495e;
        }
        
        .empty-cart p {
            font-size: 1.1em;
            margin-bottom: 30px;
        }
        
        .cart-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .cart-table th {
            background: linear-gradient(135deg, #34495e, #2c3e50);
            color: white;
            padding: 20px;
            text-align: left;
            font-weight: bold;
            font-size: 1.1em;
        }
        
        .cart-table td {
            padding: 20px;
            border-bottom: 1px solid #ecf0f1;
            vertical-align: middle;
        }
        
        .cart-table tr:hover {
            background: #f8f9fa;
        }
        
        .product-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .product-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(45deg, #3498db, #2980b9);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.5em;
        }
        
        .product-details h3 {
            color: #2c3e50;
            margin-bottom: 5px;
            font-size: 1.2em;
        }
        
        .product-details p {
            color: #7f8c8d;
            font-size: 0.9em;
        }
        
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .quantity-input {
            width: 60px;
            padding: 8px;
            border: 2px solid #ddd;
            border-radius: 8px;
            text-align: center;
            font-size: 1em;
            transition: border-color 0.3s ease;
        }
        
        .quantity-input:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 10px rgba(52, 152, 219, 0.3);
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
            font-size: 0.9em;
        }
        
        .btn-update {
            background: linear-gradient(45deg, #27ae60, #2ecc71);
            color: white;
        }
        
        .btn-update:hover {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(46, 204, 113, 0.3);
        }
        
        .btn-delete {
            background: linear-gradient(45deg, #e74c3c, #c0392b);
            color: white;
        }
        
        .btn-delete:hover {
            background: linear-gradient(45deg, #c0392b, #e74c3c);
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(231, 76, 60, 0.3);
        }
        
        .price {
            font-size: 1.2em;
            font-weight: bold;
            color: #e74c3c;
        }
        
        .total-section {
            background: linear-gradient(135deg, #f39c12, #e67e22);
            color: white;
            padding: 25px;
            margin-top: 30px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(243, 156, 18, 0.3);
        }
        
        .total-amount {
            font-size: 2.5em;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            margin-bottom: 10px;
        }
        
        .checkout-section {
            text-align: center;
            margin-top: 30px;
        }
        
        .checkout-btn {
            background: linear-gradient(45deg, #9b59b6, #8e44ad);
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 25px;
            font-size: 1.2em;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 6px 20px rgba(155, 89, 182, 0.3);
        }
        
        .checkout-btn:hover {
            background: linear-gradient(45deg, #8e44ad, #9b59b6);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(155, 89, 182, 0.4);
        }
        
        .checkout-btn:disabled {
            background: #bdc3c7;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        
        @media (max-width: 768px) {
            .cart-table {
                font-size: 0.9em;
            }
            
            .cart-table th,
            .cart-table td {
                padding: 15px 10px;
            }
            
            .product-info {
                flex-direction: column;
                text-align: center;
                gap: 10px;
            }
            
            .quantity-controls {
                flex-direction: column;
                gap: 5px;
            }
            
            .action-buttons {
                flex-direction: column;
                gap: 5px;
            }
            
            .header h1 {
                font-size: 2em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🛒 Giỏ hàng</h1>
            <p>Quản lý sản phẩm trong giỏ hàng của bạn</p>
        </div>
        
        <div class="nav-bar">
            <a href="ModelList.jsp" class="back-link">
                ← Tiếp tục mua sắm
            </a>
            <div></div>
        </div>
        
        <div class="cart-content">
            <c:choose>
                <c:when test="${cart.lineItemCount==0}">
                    <div class="empty-cart">
                        <div class="empty-cart-icon">🛒</div>
                        <h2>Giỏ hàng trống</h2>
                        <p>Bạn chưa có sản phẩm nào trong giỏ hàng</p>
                        <a href="ModelList.jsp" class="back-link">
                            🛍️ Bắt đầu mua sắm
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="cart-table">
                        <thead>
                            <tr>
                                <th>Sản phẩm</th>
                                <th>Số lượng</th>
                                <th>Đơn giá</th>
                                <th>Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int index = 0;
                            %>
                            <c:forEach var="cartItem" items="${cart.cartItems}">
                                <form name="item" method="POST" action="CartController">
                                    <tr>
                                        <td>
                                            <div class="product-info">
                                                <div class="product-icon">📱</div>
                                                <div class="product-details">
                                                    <h3><c:out value="${cartItem.strModelDescription}" /></h3>
                                                    <p>Mã: <c:out value="${cartItem.strPartNumber}" /></p>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="quantity-controls">
                                                <input type='hidden' name='ItemIndex' value='<%= ++index %>'>
                                                <input type='number' name="quantity" value='<c:out value="${cartItem.iQuantity}"/>' min="1" class="quantity-input">
                                                <div class="action-buttons">
                                                    <button type="submit" name="action" value="Update" class="btn btn-update">
                                                        ✏️ Cập nhật
                                                    </button>
                                                    <button type="submit" name="action" value="Delete" class="btn btn-delete">
                                                        🗑️ Xóa
                                                    </button>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="price">$<c:out value="${cartItem.dblUnitCost}" /></td>
                                        <td class="price">$<c:out value="${cartItem.dblTotalCost}" /></td>
                                    </tr>
                                </form>
                            </c:forEach>
                        </tbody>
                    </table>
                    
                    <div class="total-section">
                        <div class="total-amount">
                            $<c:out value="${cart.dblOrderTotal}" />
                        </div>
                        <p>Tổng cộng</p>
                    </div>
                    
                    <div class="checkout-section">
                        <button class="checkout-btn" onclick="alert('Tính năng thanh toán sẽ được phát triển!')">
                            💳 Thanh toán
                        </button>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
