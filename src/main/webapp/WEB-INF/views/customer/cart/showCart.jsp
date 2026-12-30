<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<title>Giỏ Hàng</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>
</head>
<body>
	<div class="row">
		<!-- Header -->
		<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
		<!-- Navigation Bar -->
		<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>

		<!-- Breadcrumb - Banner -->
		<section
			style="background: url(${env}/customer/img/banner-detail.png) center center/cover no-repeat; height: 120px;">
			<div aria-label="breadcrumb" class="container" style="width: 75%;">
			</div>
		</section>

		<!--Cart-->

		<section class="container-cart">
			<h1 class="cart-title">Giỏ hàng của bạn</h1>

			<div class="cart-grid mx-auto" style="width: 75%;">
				<!-- LEFT: -->
				<div class="cart-card">
					<table class="cart-table">
						<thead>
							<tr>
								<th>SẢN PHẨM</th>
								<th>GIÁ</th>
								<th>SỐ LƯỢNG</th>
								<th>THÀNH TIỀN</th>
								<th></th>
							</tr>
						</thead>
						<tbody id="cart-items">
							<c:forEach var="cartItem" items="${cartItems}">
								<c:if test="${cartItem.quantity > 0}">
									<tr data-price="${cartItem.product.price}"
										data-product-id="${cartItem.product.id}">
										<td>
											<div class="product-cell">
												<img class="product-thumb"
													src="${env}/resources/images/product/${cartItem.product.avatar}"
													alt="">
												<div>
													<div class="product-title">${cartItem.product.name}</div>
													<div class="product-meta">100g • Chất lượng</div>
												</div>
											</div>
										</td>
										<td class="muted"><fmt:formatNumber
												value="${cartItem.product.price}" type="number"
												pattern="#,###" /> ₫</td>
										<td>
											<div class="qty-control">
												<button class="qty-decrease" disabled>
													<i class="fa-solid fa-minus"></i>
												</button>
												<div class="qty-value">${cartItem.quantity}</div>
												<button class="qty-increase ">
													<i class="fa-solid fa-plus"></i>
												</button>
											</div>
										</td>
										<td class="subtotal"><fmt:formatNumber
												value="${cartItem.product.price * cartItem.quantity}"
												type="number" pattern="#,###" /> ₫</td>
										<td class="text-end"><span class="remove-btn" title="Xóa">
												<i class="fa-regular fa-circle-xmark"
												style="font-size: 25px;"></i>
										</span> <!-- Form ẩn để fallback -->
											<form class="remove-form" style="display: none;"
												method="post"
												action="${env}/products/delete-cart-product/${cartItem.product.id}">
												<input type="hidden" name="${_csrf.parameterName}"
													value="${_csrf.token}" />
											</form></td>
									</tr>
								</c:if>
							</c:forEach>

						</tbody>
					</table>
				</div>
				<!-- RIGHT: -->
				<div class="summary-card">
					<h5
						style="font-weight: 500; font-size: 25px; line-height: 150%; letter-spacing: 0%;">Tổng
						giỏ hàng</h5>
					<div class="summary-row">
						<span>Tạm tính</span>
						<div id="summary-subtotal" class="muted">${totalPrice}</div>
					</div>
					<div class="summary-row">
						<span>Phí vận chuyển</span>
						<div class="muted">Miễn phí</div>
					</div>
					<div class="summary-total">
						<label>Tổng</label>
						<div id="summary-total">${totalPrice}</div>
					</div>

					<div class="alert alert-success py-2 px-3 small mb-3">
						<i class="fa-solid fa-ticket me-1"></i>
						Có mã giảm giá? Bạn có thể áp dụng ở bước thanh toán hoặc xem
						<a href="/vouchers" class="fw-semibold text-success">Kho Voucher</a>.
					</div>

					<form action="${pageContext.request.contextPath}/order/checkout"
						method="post">
						<input type="hidden" name="${_csrf.parameterName}"
							value="${_csrf.token}" />
						<button type="submit" class="checkout-btn">Tiến hành
							thanh toán</button>
					</form>
				</div>
			</div>
		</section>

		<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>

		<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
</body>
</html>
