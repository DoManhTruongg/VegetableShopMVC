<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>Chi Tiết Đơn Hàng #${id} - Vegetable Shop Admin</title>
    <jsp:include page="/WEB-INF/views/administrator/layout/css.jsp" />
</head>
<body class="sb-nav-fixed">
    <jsp:include page="/WEB-INF/views/administrator/layout/header.jsp" />
    <div id="layoutSidenav">
        <jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp" />
        <div id="layoutSidenav_content">
            <main>
                <div class="container-fluid px-3 px-md-4">
                    <div class="vs-page-header">
                        <div>
                            <h1 class="vs-page-title">Chi Tiết Đơn Hàng #${order.id}</h1>
                            <p class="vs-page-subtitle">Ngày đặt: <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm" /></p>
                        </div>
                        <div class="d-flex gap-2">
                            <a href="/admin/orders/updates/${order.id}" class="btn btn-warning btn-sm rounded-pill px-3">
                                <i class="fas fa-pen me-1"></i> Cập nhật trạng thái
                            </a>
                            <a href="/admin/orders" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                                <i class="fas fa-arrow-left me-1"></i> Quay lại
                            </a>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <div class="vs-card h-100">
                                <div class="vs-card-header"><i class="fas fa-user text-primary me-2"></i>Thông tin người nhận</div>
                                <div class="vs-card-body small">
                                    <div class="mb-2"><strong>Họ tên:</strong> ${order.fullname}</div>
                                    <div class="mb-2"><strong>Số điện thoại:</strong> ${order.phone}</div>
                                    <div class="mb-2"><strong>Email:</strong> ${not empty order.email ? order.email : '—'}</div>
                                    <div class="mb-2"><strong>Địa chỉ giao:</strong> ${order.shippingAddress}</div>
                                    <div><strong>Ghi chú:</strong> ${not empty order.note ? order.note : 'Không có'}</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="vs-card h-100">
                                <div class="vs-card-header"><i class="fas fa-receipt text-success me-2"></i>Thanh toán &amp; Trạng thái</div>
                                <div class="vs-card-body small">
                                    <div class="d-flex justify-content-between mb-2">
                                        <span>Trạng thái:</span>
                                        <c:choose>
                                            <c:when test="${order.status == 'COMPLETED' || order.status == 'COMPLETE' || order.status == 'Hoàn thành' || order.status == 'Đã giao'}">
                                                <span class="vs-badge vs-badge-success">${order.status}</span>
                                            </c:when>
                                            <c:when test="${order.status == 'Đã Huỷ' || order.status == 'Đã hủy' || order.status == 'CANCELLED' || order.status == 'CANCEL'}">
                                                <span class="vs-badge vs-badge-danger">${order.status}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="vs-badge vs-badge-warning">${order.status}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="d-flex justify-content-between mb-2">
                                        <span>Phương thức:</span><strong>${order.paymentMethod}</strong>
                                    </div>
                                    <div class="d-flex justify-content-between mb-2">
                                        <span>Tạm tính:</span>
                                        <span><fmt:formatNumber value="${order.subtotal > 0 ? order.subtotal : order.total}" type="number" maxFractionDigits="0" /> ₫</span>
                                    </div>
                                    <div class="d-flex justify-content-between mb-2">
                                        <span>Giảm giá voucher:</span>
                                        <span class="text-danger fw-semibold">
                                            <c:choose>
                                                <c:when test="${order.discountAmount > 0}">
                                                    -<fmt:formatNumber value="${order.discountAmount}" type="number" maxFractionDigits="0" /> ₫
                                                    <span class="vs-badge vs-badge-info ms-1">${order.voucherCode}</span>
                                                </c:when>
                                                <c:otherwise>0 ₫</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </div>
                                    <div class="d-flex justify-content-between pt-2 border-top fs-6">
                                        <strong>Tổng thanh toán:</strong>
                                        <strong class="text-success"><fmt:formatNumber value="${order.total}" type="number" maxFractionDigits="0" /> ₫</strong>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="vs-card">
                        <div class="vs-card-header"><i class="fas fa-box text-warning me-2"></i>Danh sách sản phẩm trong đơn</div>
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>Sản phẩm</th>
                                        <th class="text-end">Đơn giá</th>
                                        <th class="text-center">Số lượng</th>
                                        <th class="text-end">Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:if test="${empty orderDetails}">
                                        <tr><td colspan="4" class="text-center text-muted py-4">Không có sản phẩm nào trong đơn hàng này.</td></tr>
                                    </c:if>
                                    <c:forEach var="item" items="${orderDetails}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <img src="${env}/resources/images/product/${item.product.avatar}" alt="${item.product.name}"
                                                         class="vs-thumb" onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                                    <a href="/products/detail/${item.product.id}" target="_blank" class="fw-semibold text-dark text-decoration-none">
                                                        ${item.product.name}
                                                    </a>
                                                </div>
                                            </td>
                                            <td class="text-end"><fmt:formatNumber type="number" value="${item.price}" maxFractionDigits="0" /> ₫</td>
                                            <td class="text-center fw-semibold">${item.quantity}</td>
                                            <td class="text-end fw-semibold text-success">
                                                <fmt:formatNumber type="number" value="${item.price * item.quantity}" maxFractionDigits="0" /> ₫
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />
</body>
</html>
