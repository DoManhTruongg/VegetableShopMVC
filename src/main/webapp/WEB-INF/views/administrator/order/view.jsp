<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<title>View Order  - Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp" />
<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />
</head>

<body class="sb-nav-fixed">

	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp" />

	<div id="layoutSidenav">
		<jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp" />

		<div id="layoutSidenav_content">
			<main>
				<div class="container-fluid px-4">
					<h1 class="mt-4">Orders</h1>
					<ol class="breadcrumb mb-4">
						<li class="breadcrumb-item"><a href="/admin">Dashboard</a></li>
						<li class="breadcrumb-item"><a href="/admin/order">Orders</a></li>
						<li class="breadcrumb-item active">View Detail</li>
					</ol>

					<div class="mt-5">
						<div class="row">
							<div class="col-12 mx-auto">
								<div class="d-flex justify-content-between">
									<h3>Order Detail (ID = ${id})</h3>
									<span>Status: ${order.status}</span>
								</div>
								<hr />

								<div class="table-responsive">
									<table class="table table-bordered table-hover">
										<thead>
											<tr>
												<th>Product Image</th>
												<th>Name</th>
												<th>Price</th>
												<th>Quantity</th>
												<th>Total</th>
											</tr>
										</thead>
										<tbody>
											<c:if test="${empty orderDetails}">
												<tr>
													<td colspan="5" class="text-center">No products in
														this order</td>
												</tr>
											</c:if>

											<c:forEach var="item" items="${orderDetails}">
												<tr>
													<td><img src="${env}/resources/images/product/${item.product.avatar}"
														alt="${item.product.name}"
														class="img-fluid rounded-circle"
														style="width: 80px; height: 80px;"></td>
													<td><a href="/product/${item.product.id}"
														target="_blank" class = "text-decoration-none"> ${item.product.name} </a></td>
													<td><fmt:formatNumber type="number"
															value="${item.price}" /> đ</td>
													<td>${item.quantity}</td>
													<td><fmt:formatNumber type="number"
															value="${item.price * item.quantity}" /> đ</td>
												</tr>
											</c:forEach>
										</tbody>
									</table>
								</div>

								<div class="mt-3">
									<strong>Order Total: </strong>
									<fmt:formatNumber type="number" value="${order.total}" />
									đ
								</div>

								<a href="/admin/orders" class="btn btn-success mt-3">Back</a>
							</div>
						</div>
					</div>

				</div>
			</main>

			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
		</div>
	</div>

</body>
</html>
