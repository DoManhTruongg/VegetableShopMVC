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
<meta name="description" content="" />
<meta name="author" content="" />
<title>Slide - SB Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp"></jsp:include>
<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp"></jsp:include>
</head>
<body class="sb-nav-fixed">
	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>
	<div id="layoutSidenav">
		<jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp"></jsp:include>
		<div id="layoutSidenav_content">
			<main>
				<div class="container-fluid px-4">
					<h1 class="mt-4">Slide</h1>
					<ol class="breadcrumb mb-4">
						<li class="breadcrumb-item active">Slide</li>
					</ol>
				</div>
				<div class="container mt-5">
					<div class="row">
						<div class="col-12 mx-auto">
							<div class="d-flex justify-content-between">
								<h3>Table Slide</h3>
								<a href="/admin/slides/create" class="btn btn-primary">Create
									a Slide</a>
							</div>

							<hr />
							<table class="table table-bordered table-hover">
								<thead>
									<tr>
										<th>ID</th>
										<th>Title</th>
										<th>Image</th>
										<th>Status</th>
										<th>Actions</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="slide" items="${slides}">
										<tr>
											<th>${slide.id}</th>
											<td>${slide.title}</td>
											<td><img src="${env}/customer/img/${slide.imageUrl}"
												alt="${slide.title}" style="width: 100px;"></td>
											<td><c:choose>
													<c:when test="${slide.isActive}">Hiển thị</c:when>
													<c:otherwise>Ẩn</c:otherwise>
												</c:choose></td>
											<td><a class="btn btn-success"
												href="/admin/slides/view/${slide.id}">View</a> <a
												class="btn btn-warning mx-2"
												href="/admin/slides/update/${slide.id}">Update</a>
												<button type="button" class="btn btn-danger"
													data-bs-toggle="modal"
													data-bs-target="#confirmDeleteModal-${slide.id}">
													Delete</button>

												<div class="modal fade" id="confirmDeleteModal-${slide.id}"
													tabindex="-1"
													aria-labelledby="confirmDeleteModalLabel-${slide.id}"
													aria-hidden="true">
													<div class="modal-dialog">
														<div class="modal-content">
															<div class="modal-header">
																<h5 class="modal-title"
																	id="confirmDeleteModalLabel-${slide.id}">Xác nhận
																	xóa</h5>
																<button type="button" class="btn-close"
																	data-bs-dismiss="modal" aria-label="Đóng"></button>
															</div>
															<div class="modal-body">
																Bạn có chắc chắn muốn xóa slide <strong>${slide.title}</strong>
																không?
															</div>
															<div class="modal-footer">
																<button type="button" class="btn btn-secondary"
																	data-bs-dismiss="modal">Hủy</button>
																<a href="/admin/slides/delete/${slide.id}"
																	class="btn btn-danger">Xóa</a>
															</div>
														</div>
													</div>
												</div></td>
										</tr>
									</c:forEach>

									<c:if test="${empty slides}">
										<tr>
											<td colspan="5" class="text-muted">Chưa có slide nào.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</div>
				</div>
			</main>
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
		</div>
	</div>
</body>
</html>
