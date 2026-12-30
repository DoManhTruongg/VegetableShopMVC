<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>Thanh Toán - Vegetable Shop</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
</head>
<body>
    <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

    <section style="background: url(${env}/customer/img/banner-detail.png) center/cover no-repeat; height:120px;"></section>

    <section id="checkout" style="margin-bottom: 10%;">
        <div class="container">
            <h2 class="section-title text-center" style="margin-top: 4%; margin-bottom: 4%;">Thanh Toán</h2>

            <div class="row g-4 mx-auto" style="width: 100%;">
                <!-- Left: Shipping & Payment Info -->
                <div class="col-lg-7">
                    <div class="checkout-section p-4 shadow-sm rounded-3 bg-white border">
                        <h5 class="mb-4 fw-bold">Thông tin thanh toán</h5>
                        <form id="checkoutForm" method="post"
                              action="${pageContext.request.contextPath}/order/checkout/final" class="row g-3" novalidate>
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                            <input type="hidden" name="voucherCode" id="hiddenVoucherCode" value="" />

                            <div class="col-md-6 vs-field-group">
                                <label class="form-label fw-semibold small">Họ <span class="text-danger">*</span></label>
                                <input name="firstName" type="text" class="form-control" data-label="Họ" maxlength="50" required />
                                <div class="vs-field-error"></div>
                            </div>
                            <div class="col-md-6 vs-field-group">
                                <label class="form-label fw-semibold small">Tên <span class="text-danger">*</span></label>
                                <input name="lastName" type="text" class="form-control" data-label="Tên" maxlength="50" required />
                                <div class="vs-field-error"></div>
                            </div>
                            <div class="col-12 vs-field-group">
                                <label class="form-label fw-semibold small">Địa chỉ giao hàng <span class="text-danger">*</span></label>
                                <input name="address" type="text" class="form-control" data-label="Địa chỉ" minlength="5" maxlength="250"
                                       value="${userLogin.address}" placeholder="Số nhà, tên đường, phường/xã..." required />
                                <div class="vs-field-error"></div>
                            </div>
                            <div class="col-md-6 vs-field-group">
                                <label class="form-label fw-semibold small">Email</label>
                                <input name="email" type="email" class="form-control" value="${userLogin.email}" disabled />
                            </div>
                            <div class="col-md-6 vs-field-group">
                                <label class="form-label fw-semibold small">Số điện thoại <span class="text-danger">*</span></label>
                                <input name="phone" type="tel" class="form-control" data-label="Số điện thoại" data-rule="phone"
                                       value="${userLogin.phone}" placeholder="VD: 0912345678" required />
                                <div class="vs-field-error"></div>
                            </div>
                            <div class="col-12 vs-field-group">
                                <label class="form-label fw-semibold small">Ghi chú đơn hàng</label>
                                <textarea name="note" class="form-control" rows="3" maxlength="500" data-label="Ghi chú" placeholder="Ghi chú về đơn hàng của bạn..."></textarea>
                                <div class="vs-field-error"></div>
                            </div>
                            <div class="col-12">
                                <h5 class="mt-2 mb-2 fw-bold">Phương thức thanh toán</h5>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="paymentMethod" value="COD" checked />
                                    <label class="form-check-label">Thanh toán khi nhận hàng (COD)</label>
                                </div>
                            </div>
                            <div class="col-12 mt-3">
                                <button type="button" class="btn btn-success btn-lg px-5 rounded-pill" onclick="submitOrder()">
                                    <i class="fa-solid fa-check me-2"></i>Đặt hàng
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Right: Order Summary + Voucher -->
                <div class="col-lg-5">
                    <div class="order-summary-card p-4 shadow-sm rounded-3 bg-white border">
                        <h5 class="mb-3 fw-bold">Tóm tắt đơn hàng</h5>

                        <c:forEach var="item" items="${orderItems}">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div class="d-flex align-items-center gap-2">
                                    <img src="${env}/resources/images/product/${item.product.avatar}" alt="${item.product.name}"
                                         style="width:64px;height:56px;object-fit:cover;" class="rounded border">
                                    <div>
                                        <div class="fw-semibold small">${item.product.name}</div>
                                        <div class="text-muted small">SL: ${item.quantity}</div>
                                    </div>
                                </div>
                                <span class="fw-semibold small">
                                    <fmt:formatNumber value="${item.product.price * item.quantity}" type="number" maxFractionDigits="0" /> ₫
                                </span>
                            </div>
                        </c:forEach>

                        <hr>

                        <!-- Voucher Input Box -->
                        <div class="mb-3">
                            <div class="d-flex justify-content-between align-items-center mb-1">
                                <label class="form-label fw-semibold small mb-0">
                                    <i class="fa-solid fa-ticket text-success me-1"></i>Mã giảm giá (Voucher)
                                </label>
                                <button type="button" class="btn btn-link btn-sm text-success p-0 text-decoration-none"
                                        data-bs-toggle="modal" data-bs-target="#voucherPickerModal">
                                    Chọn mã
                                </button>
                            </div>
                            <div class="input-group">
                                <input type="text" id="voucherCodeInput" class="form-control text-uppercase" placeholder="Nhập mã voucher..." />
                                <button type="button" id="applyVoucherBtn" class="btn btn-success" onclick="applyVoucher()">Áp dụng</button>
                                <button type="button" id="removeVoucherBtn" class="btn btn-outline-danger d-none" onclick="removeVoucher()">Gỡ</button>
                            </div>
                            <div id="voucherFeedback" class="small mt-1"></div>
                        </div>

                        <hr>

                        <div class="summary-item d-flex justify-content-between mb-2">
                            <span class="text-muted">Tạm tính:</span>
                            <span id="checkoutSubtotal"><fmt:formatNumber value="${order.subtotal > 0 ? order.subtotal : order.total}" type="number" maxFractionDigits="0" /> ₫</span>
                        </div>
                        <div class="summary-item d-flex justify-content-between mb-2">
                            <span class="text-muted">Giảm giá voucher:</span>
                            <span id="checkoutDiscount" class="text-danger fw-semibold">0 ₫</span>
                        </div>
                        <div class="summary-item d-flex justify-content-between mb-2">
                            <span class="text-muted">Phí vận chuyển:</span>
                            <span class="text-success fw-semibold">Miễn phí</span>
                        </div>
                        <div class="summary-total d-flex justify-content-between fw-bold fs-5 border-top pt-3 mt-2">
                            <span>Tổng cộng:</span>
                            <span id="checkoutFinalTotal" class="text-success"><fmt:formatNumber value="${order.total}" type="number" maxFractionDigits="0" /> ₫</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Voucher Picker Modal -->
    <div class="modal fade" id="voucherPickerModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold"><i class="fa-solid fa-ticket text-success me-2"></i>Chọn Voucher áp dụng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <c:if test="${not empty savedUsableVouchers}">
                        <h6 class="fw-bold text-success mb-2">Voucher đã lưu của bạn</h6>
                        <div class="list-group mb-3">
                            <c:forEach var="v" items="${savedUsableVouchers}">
                                <button type="button" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center"
                                        onclick="pickVoucher('${v.code}')">
                                    <div>
                                        <span class="badge bg-success me-2">${v.code}</span>
                                        <strong>${v.name}</strong>
                                        <div class="small text-muted">
                                            Đơn tối thiểu <fmt:formatNumber value="${v.minOrderValue}" pattern="#,##0" /> ₫ · HSD: ${v.endDate.toString().replace('T', ' ')}
                                        </div>
                                    </div>
                                    <span class="text-success fw-semibold small">Áp dụng</span>
                                </button>
                            </c:forEach>
                        </div>
                    </c:if>

                    <h6 class="fw-bold mb-2">Voucher đang khả dụng</h6>
                    <div class="list-group">
                        <c:forEach var="v" items="${publicVouchers}">
                            <button type="button" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center"
                                    onclick="pickVoucher('${v.code}')">
                                <div>
                                    <span class="badge bg-success bg-opacity-10 text-success border border-success me-2">${v.code}</span>
                                    <strong>${v.name}</strong>
                                    <div class="small text-muted">
                                        Đơn tối thiểu <fmt:formatNumber value="${v.minOrderValue}" pattern="#,##0" /> ₫ · Còn ${v.remainingUsage} lượt
                                    </div>
                                </div>
                                <span class="text-success fw-semibold small">Chọn</span>
                            </button>
                        </c:forEach>
                        <c:if test="${empty publicVouchers}">
                            <div class="text-center text-muted py-3">Hiện chưa có voucher khả dụng.</div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
</body>
</html>
