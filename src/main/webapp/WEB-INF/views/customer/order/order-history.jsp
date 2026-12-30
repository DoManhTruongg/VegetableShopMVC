<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
			<!DOCTYPE html>
			<html lang="vi">

			<head>
				<meta charset="utf-8" />
				<title>Lịch sử mua hàng</title>
				<meta name="viewport" content="width=device-width, initial-scale=1" />
				<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>
			</head>

			<body>
				<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
				<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>

				<section
					style="background: url(${env}/customer/img/banner-detail.png) center center/cover no-repeat; height: 120px;">
					<div aria-label="breadcrumb" class="container" style="width: 75%;"></div>
				</section>

				<!-- Modal xác nhận hủy đơn -->
				<div id="cancelModal" class="modal">
					<div class="modal-content">
						<p>Bạn có chắc chắn muốn hủy đơn hàng này?</p>
						<div class="modal-actions">
							<button id="confirmCancel" class="btn btn-danger">Hủy</button>
							<button id="closeModal" class="btn btn-secondary">Đóng</button>
						</div>
					</div>
				</div>

				<section class="container" style="width: 100%;">
					<h1 class="cart-title">Lịch sử mua hàng</h1>

					<c:if test="${empty orders}">
						<p>Không có đơn hàng nào được tạo</p>
					</c:if>

					<c:forEach var="order" items="${orders}" varStatus="s">
						<div class="mb-4 p-3 border rounded">
							<div class=" mb-4 p-3 border rounded d-flex justify-content-between align-items-center">
								<!-- Bên trái: thông tin đơn hàng -->
								<div>
									<h4>Đơn hàng #${s.index + 1} - Trạng thái: ${order.status}</h4>
								</div>

								<!-- Bên phải: tổng tiền đơn hàng -->
								<div class="summary-total-history text-end d-flex align-items-center flex-wrap gap-3">
									<div class="text-end">
										<c:if test="${order.discountAmount > 0}">
											<div class="small text-muted">
												Tạm tính: <fmt:formatNumber value="${order.subtotal > 0 ? order.subtotal : order.total}" type="number" pattern="#,###" /> ₫
												· Giảm (<span class="text-success fw-semibold">${order.voucherCode}</span>):
												<span class="text-danger">-<fmt:formatNumber value="${order.discountAmount}" type="number" pattern="#,###" /> ₫</span>
											</div>
										</c:if>
										<div style="font-size: 18px; font-weight: 600;">
											Tổng đơn hàng:
											<span class="text-success"><fmt:formatNumber value="${order.total}" type="number" pattern="#,###" /> ₫</span>
										</div>
									</div>
									<div>
										<c:choose>
											<c:when test="${order.status == 'PENDING'}">
												<form method="post" action="${env}/order/cancel/${order.id}"
													style="display: inline;">
													<input type="hidden" name="${_csrf.parameterName}"
														value="${_csrf.token}" />
													<button type="button" class="btn btn-danger btn-sm"
														onclick="openCancelModal(this.form)">Hủy đơn</button>
												</form>
											</c:when>
											<c:otherwise>
												<button class="btn btn-secondary btn-sm" disabled>Không
													thể hủy</button>
											</c:otherwise>
										</c:choose>
									</div>

								</div>
							</div>

							<table class="cart-table table table-bordered mt-2">
								<thead>
									<tr>
										<th>SẢN PHẨM</th>
										<th>GIÁ</th>
										<th>SỐ LƯỢNG</th>
										<th>THÀNH TIỀN</th>

									</tr>
								</thead>
								<tbody>
									<c:forEach var="orderItem" items="${order.items}">
										<tr>
											<td>
												<div class="product-cell d-flex align-items-center">
													<img class="product-thumb rounded-circle me-3"
														src="${env}/resources/images/product/${orderItem.product.avatar}"
														alt="${orderItem.product.name}"
														style="width: 80px; height: 80px;">
													<div>
														<div class="product-title">${orderItem.product.name}</div>
														<div class="product-meta">Chi tiết sản phẩm</div>
													</div>
												</div>
											</td>
											<td class="muted">
												<fmt:formatNumber value="${orderItem.price}" type="number"
													pattern="#,###" /> ₫
											</td>
											<td>
												<div class="qty-control d-flex align-items-center">
													<button class="qty-decrease" disabled></button>
													<div class="qty-value mx-2">${orderItem.quantity}</div>
													<button class="qty-increase" disabled></button>
												</div>
											</td>
											<td class="subtotal">
												<fmt:formatNumber value="${orderItem.price * orderItem.quantity}"
													type="number" pattern="#,###" /> ₫
											</td>

										</tr>
									</c:forEach>
								</tbody>
							</table>
						</div>
					</c:forEach>
				</section>

				<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>
				<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
			</body>

			</html>