<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<meta name="description" content="" />
<meta name="author" content="" />
<title>View Slide - Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp"></jsp:include>
<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp"></jsp:include>
</head>

<body class="sb-nav-fixed">
	<!-- Header -->
	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>

	<div id="layoutSidenav">
		<!-- Sidebar -->
		<jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp"></jsp:include>

		<!-- Content -->
		<div id="layoutSidenav_content">
			<main>
				<div class="container-fluid px-4">
					<h1 class="mt-4">View Slide ${id}</h1>
					<ol class="breadcrumb mb-4"></ol>
				</div>

				<div class="card mb-3 mx-auto" style="max-width: 800px;">
					<div class="row g-0">
						<!-- Cột ảnh -->
						<div class="col-md-4">
							<img src="${env}/resources/images/slide/${slide.imageUrl}"
								alt="${slide.title}" width="100%" height="100%">
						</div>

						<!-- Cột nội dung -->
						<div class="col-md-8">
							<div class="card-header">ID: ${slide.id}</div>
							<ul class="list-group list-group-flush">
								<li class="list-group-item">Title: ${slide.title}</li>
								<li class="list-group-item">Subtitle: ${slide.subtitle}</li>
								<li class="list-group-item">Description:
									${slide.description}</li>
								<li class="list-group-item">Button Text:
									${slide.buttonText}</li>
								<li class="list-group-item">Button Link:
									${slide.buttonLink}</li>
								<li class="list-group-item">Order Index:
									${slide.orderIndex}</li>
								<li class="list-group-item">Status: <c:choose>
										<c:when test="${slide.isActive}">
											<span class="badge bg-success">Active</span>
										</c:when>
										<c:otherwise>
											<span class="badge bg-secondary">Inactive</span>
										</c:otherwise>
									</c:choose>
								</li>
							</ul>
						</div>
					</div>
				</div>

				<div class="d-flex justify-content-center align-items-center mt-4">
					<a href="/admin/slides" class="btn btn-success px-4">Back</a>
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
		</div>
	</div>
</body>
</html>
