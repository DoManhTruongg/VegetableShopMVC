<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<meta name="description" content="" />
<meta name="author" content="" />
<title>Product - SB Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp"></jsp:include>
<!-- Js -->
	<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp"></jsp:include>
</head>
<body class="sb-nav-fixed">
	<!-- header -->
	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>
	<!-- end header -->
	<div id="layoutSidenav">
		<!-- SideNav -->
		<jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp"></jsp:include>
		<!-- end SideNav -->
		<div id="layoutSidenav_content">
			<main>
				<div class="container-fluid px-4">
					<h1 class="mt-4">Product</h1>
					<ol class="breadcrumb mb-4">
						<li class="breadcrumb-item active">Product</li>
					</ol>
				</div>
				<div class="container mt-5">
					<div class="row">
						<div class="col-12 mx-auto">
							<div class="d-flex justify-content-between">
								<h3>Table Product</h3>
								<a href="/admin/products/creates" class="btn btn-primary">Create
									a Product</a>
							</div>

							<hr />
							<table class=" table table-bordered table-hover">
								<thead>
									<tr>
										<th>ID</th>
										<th>Name</th>
										<th>Status</th>
										<th>Quantity</th>
										<th>Price</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="product" items="${products}">

										<tr>
											<th>${product.id}</th>
											<td>${product.name}</td>
											<td>${product.status}</td>
											<td>${product.quantity}</td>
											<td><fmt:formatNumber value="${product.price}" pattern="#,##0" /> ₫</td>
											<td><a class="btn btn-success"
												href="/admin/products/views/${product.id }">View</a> <a
												class="btn btn-warning  mx-2"
												href="/admin/products/updates/${product.id }">Update</a>
												<button type="button" class="btn btn-danger"
													data-bs-toggle="modal"
													data-bs-target="#confirmDeleteModal-${product.id}">
													Delete</button> <!-- Modal cho user cụ thể -->
												<div class="modal fade" id="confirmDeleteModal-${product.id}"
													tabindex="-1"
													aria-labelledby="confirmDeleteModalLabel-${product.id}"
													aria-hidden="true">
													<div class="modal-dialog">
														<div class="modal-content">
															<div class="modal-header">
																<h5 class="modal-title"
																	id="confirmDeleteModalLabel-${product.id}">Xác nhận
																	xóa</h5>
																<button type="button" class="btn-close"
																	data-bs-dismiss="modal" aria-label="Đóng"></button>
															</div>
															<div class="modal-body">
																Bạn có chắc chắn muốn xóa user <strong>${product.name}</strong>
																không?
															</div>
															<div class="modal-footer">
																<button type="button" class="btn btn-secondary"
																	data-bs-dismiss="modal">Hủy</button>
																<a href="/admin/products/deletes/${product.id}"
																	class="btn btn-danger">Xóa</a>
															</div>
														</div>
													</div>
												</div></td>
										</tr>

									</c:forEach>

								</tbody>
							</table>
						</div>
					</div>
				</div>
			</main>
			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
			<!-- end Footer -->
		</div>
	</div>
	
</body>
</html>
