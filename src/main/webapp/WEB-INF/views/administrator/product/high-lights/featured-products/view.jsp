<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<title>View Featured Product - SB Admin</title>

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
					<h1 class="mt-4">View Featured Product ${id}</h1>
					<ol class="breadcrumb mb-4"></ol>
				</div>

				<div class="card mb-3 mx-auto" style="max-width: 800px;">
					<div class="row g-0">
						<!-- Cột ảnh -->
						<div class="col-md-4">
							<img
								src="${env}/resources/images/product/${featuredProduct.product.avatar}"
								alt="Featured Product Image" width="100%" height="100%">
						</div>

						<!-- Cột nội dung -->
						<div class="col-md-8">
							<div class="card-header">ID: ${id}</div>
							<ul class="list-group list-group-flush">
								<li class="list-group-item">Name:
									${featuredProduct.product.name}</li>
								<li class="list-group-item">Highlight Type:
									${featuredProduct.highlightType}</li>
								<li class="list-group-item">Display Order:
									${featuredProduct.displayOrder}</li>
								<li class="list-group-item">Status: <c:choose>
										<c:when test="${featuredProduct.product.status}">
											<span class="text-success">Active</span>
										</c:when>
										<c:otherwise>
											<span class="text-danger">Inactive</span>
										</c:otherwise>
									</c:choose>
								</li>
								<li class="list-group-item">Short Description:
									${featuredProduct.product.shortDesc}</li>
								<li class="list-group-item">Detail Description:
									${featuredProduct.product.detailDesc}</li>
							</ul>
						</div>
					</div>
				</div>

				<div class="d-flex justify-content-center align-items-center"
					style="display: block; margin-top: 20px;">
					<a href="/admin/products/highlights/featured" class="btn btn-success">Back</a>
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
		</div>
	</div>
</body>
</html>
