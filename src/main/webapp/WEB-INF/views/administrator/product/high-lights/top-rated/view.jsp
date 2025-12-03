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
<title>View Top Rated Product - SB Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp"></jsp:include>
<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp"></jsp:include>
</head>
<body class="sb-nav-fixed">
	<!-- Header -->
	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>

	<div id="layoutSidenav">
		<!-- Sidebar -->
		<jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp"></jsp:include>

		<div id="layoutSidenav_content">
			<main>
				<div class="container-fluid px-4">
					<h1 class="mt-4">View Top Rated Product -
						${topRatedProduct.id}</h1>
					<ol class="breadcrumb mb-4">
						<li class="breadcrumb-item"><a
							href="/admin/products/highlights/top-rated">Top Rated
								Products</a></li>
						<li class="breadcrumb-item active">View Product</li>
					</ol>
				</div>

				<div class="card mb-3 mx-auto" style="max-width: 800px;">
					<div class="row g-0">
						<!-- Cột ảnh -->
						<div class="col-md-4">
							<img
								src="${env}/resources/images/product/${topRated.product.avatar}"
								alt="Product Image" width="100%" height="100%">
						</div>

						<!-- Cột nội dung -->
						<div class="col-md-8">
							<div class="card-header">ID: ${topRated.id}</div>
							<ul class="list-group list-group-flush">
								<li class="list-group-item"><strong>Product Name:</strong>
									${topRated.product.name}</li>
								<li class="list-group-item"><strong>Price:</strong> <fmt:formatNumber
										value="${topRated.product.price}" pattern="#,##0" /> ₫
								</li>
								<li class="list-group-item"><strong>Status:</strong>
									${topRated.product.status}</li>
								<li class="list-group-item"><strong>Quantity:</strong>
									${topRated.product.quantity}</li>
								<li class="list-group-item"><strong>Short
										Description:</strong> ${topRated.product.shortDesc}</li>
								<li class="list-group-item"><strong>Detail
										Description:</strong> ${topRated.product.detailDesc}</li>
								<li class="list-group-item"><strong>Display Order:</strong>
									${topRated.displayOrder}</li>
								<li class="list-group-item"><strong>Note:</strong>
									${topRated.note}</li>
								<li class="list-group-item"><strong>Highlight
										Type:</strong> TOP_RATED</li>
							</ul>
						</div>
					</div>
				</div>

				<div class="d-flex justify-content-center align-items-center"
					style="margin-top: 20px;">
					<a href="/admin/products/highlights/top-rated"
						class="btn btn-success">Back</a>
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
		</div>
	</div>
</body>
</html>