<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<title>Thanh Toán</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>

</head>
<body>
	<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>

	<section
		style="background: url(${env}/customer/img/banner-detail.png) center/cover no-repeat; height:120px;"></section>


	<section id="checkout" style="margin-bottom: 10%;">
		<div class="container">
			<h2 class="section-title text-center"
				style="margin-top: 5%; margin-bottom: 5%;">Thanh Toán</h2>

			<div class="row g-4 mx-auto" style="width: 100%;">
				<!-- Cột bên trái: Thông tin thanh toán -->
				<div class="col-lg-7">
					<div class="checkout-section">
						<h5 class="mb-4">Thông tin thanh toán</h5>
						<form id="checkoutForm" method="post"
							action="${pageContext.request.contextPath}/order/checkout/final"
							class="row g-3">
							<input type="hidden" name="${_csrf.parameterName}"
								value="${_csrf.token}" />

							<div class="col-md-6">
								<label class="form-label">Họ</label> <input name="firstName"
									type="text" class="form-control" required />
							</div>

							<div class="col-md-6">
								<label class="form-label">Tên</label> <input name="lastName"
									type="text" class="form-control" required />
							</div>

							<div class="col-12">
								<label class="form-label">Địa chỉ</label> <input name="address"
									type="text" class="form-control"
									placeholder="Số nhà, tên đường" required />
							</div>

							<div class="col-md-6">
								<label class="form-label">Email</label> <input name="email"
									type="email" class="form-control" value="${userLogin.email}"
									required disabled="true" />
							</div>

							<div class="col-md-6">
								<label class="form-label">Số điện thoại</label> <input
									name="phone" type="text" class="form-control" required />
							</div>

							<div class="col-12">
								<label class="form-label">Ghi chú đơn hàng</label>
								<textarea name="note" class="form-control" rows="3"
									placeholder="Ghi chú về đơn hàng của bạn..."></textarea>
							</div>

							<div class="col-12">
								<h5 class="mt-3 mb-2">Phương thức thanh toán</h5>
								<div class="form-check">
									<input class="form-check-input" type="radio"
										name="paymentMethod" value="COD" checked /> <label
										class="form-check-label">Thanh toán khi nhận hàng
										(COD)</label>
								</div>
							</div>

							<div class="col-12 mt-3">
								<button type="button" class="btn btn-primary" onclick="submitOrder()">Đặt hàng</button>
							</div>
						</form>
					</div>
				</div>

				<!-- Cột bên phải: Tóm tắt đơn hàng -->
				<div class="col-lg-5">
					<div class="order-summary-card p-4 shadow-sm rounded bg-white">
						<h5 class="mb-3">Tóm tắt đơn hàng</h5>

						<c:forEach var="item" items="${orderItems}">
							<div class="d-flex justify-content-between mb-2 orderItems">
								<div class="d-flex align-items-center">
									<img src="${env}/resources/images/product/${item.product.avatar}" alt="${item.product.name}" style = "width : 110px;
										height: 95px; margin-right: 110px;" class="me-2 rounded"> <span>${item.product.name}
										x ${item.quantity}</span>
								</div>
								<span><fmt:formatNumber
										value="${item.product.price * item.quantity}" type="number" /> ₫</span>
							</div>
							
						</c:forEach>

						<hr>

						<div class="summary-item d-flex justify-content-between">
							<span>Tạm tính:</span> <span><fmt:formatNumber
									value="${order.total}" type="number" /> ₫</span>
						</div>
						<div class="summary-item d-flex justify-content-between">
							<span>Phí vận chuyển:</span> <span>Miễn phí</span>
						</div>
						<div
							class="summary-total d-flex justify-content-between fw-bold border-top pt-2 mt-2">
							<span>Tổng cộng:</span> <span><fmt:formatNumber
									value="${order.total}" type="number" /> ₫</span>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
</body>
</html>
