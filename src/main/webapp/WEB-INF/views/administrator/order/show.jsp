<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Orders - Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp" />
</head>
<body class="sb-nav-fixed">
	<!-- Header -->
	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp" />

	<div id="layoutSidenav">
		<!-- Sidebar -->
		<jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp" />

		<div id="layoutSidenav_content">
			<main>
				<div class="container-fluid px-4">
					<h1 class="mt-4">Manage Orders</h1>
					<ol class="breadcrumb mb-4">
						<li class="breadcrumb-item"><a href="/admin">Dashboard</a></li>
						<li class="breadcrumb-item active">Orders</li>
					</ol>

					<div class="card mb-4">
						<div class="card-header">
							<i class="fas fa-table me-1"></i> Orders List
						</div>
						<div class="card-body">
							<div class="table-responsive">
								<table class="table table-bordered table-hover">
									<thead class="table-dark">
										<tr>
											<th>ID</th>
											<th>Total Price</th>
											<th>User</th>
											<th>Status</th>
											<th>Action</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="order" items="${orders}">
											<tr>
												<td>${order.id}</td>
												<td><fmt:formatNumber type="number"
														value="${order.total}" /> đ</td>
												<td>${order.fullname}</td>
												<td>${order.status}</td>
												<td><a href="/admin/orders/views/${order.id}"
													class="btn btn-success btn-sm">View</a> <a
													href="/admin/orders/updates/${order.id}"
													class="btn btn-warning btn-sm mx-1">Update</a> <a
													href="/admin/orders/delete/${order.id}"
													class="btn btn-danger btn-sm">Delete</a></td>
											</tr>
										</c:forEach>
										<c:if test="${empty orders}">
											<tr>
												<td colspan="5" class="text-center">No orders found</td>
											</tr>
										</c:if>
									</tbody>
								</table>
							</div>
						</div>
					</div>

				</div>
			</main>
			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />
</body>
</html>
