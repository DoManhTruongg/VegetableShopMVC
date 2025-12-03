<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Update Order - Admin</title>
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
						<li class="breadcrumb-item active">Update</li>
					</ol>

					<div class="mt-5">
						<div class="row">
							<div class="col-md-6 col-12 mx-auto">
								<h3>Update Order</h3>
								<hr />

								<form:form method="post" action="/admin/orders/update"
									modelAttribute="newOrder" class="row g-3">

									<!-- Hidden ID -->
									<form:input type="hidden" path="id" />

									<!-- Order Info -->
									<div class="mb-3">
										<label>Order ID: ${newOrder.id}</label> &nbsp;&nbsp; <label>Total:
											<fmt:formatNumber type="number" value="${newOrder.total}" />
											đ
										</label>
									</div>

									<!-- User Info -->
									<div class="mb-3 col-12 col-md-6">
										<label class="form-label">User:</label>
										<form:input type="text" class="form-control" disabled="true"
											path="fullname" />
									</div>

									<!-- Status -->
									<div class="mb-3 col-12 col-md-6">
										<label class="form-label">Status:</label>
										<form:select class="form-select" path="status">
											<form:option value="PENDING">PENDING</form:option>
											<form:option value="SHIPPING">SHIPPING</form:option>
											<form:option value="COMPLETE">COMPLETE</form:option>
											<form:option value="CANCEL">CANCEL</form:option>
										</form:select>
									</div>

									<div class="col-12 mb-3">
										<button type="submit" class="btn btn-warning">Update</button>
									</div>

								</form:form>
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
