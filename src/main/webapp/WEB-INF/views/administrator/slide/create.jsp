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
	<!-- Header -->
	<jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>

	<div id="layoutSidenav">
		<!-- Sidebar -->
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
						<div class="col-md-10 col-12 mx-auto">
							<h3>Create a Slide</h3>
							<hr />
							<form:form method="post" action="/admin/slides/create"
								modelAttribute="newSlide" enctype="multipart/form-data">
								<div class="row">
									<!-- Cột bên trái -->
									<div class="col-md-6">
										<div class="mb-3">
											<label class="form-label">Title:</label>
											<form:input path="title" type="text" class="form-control" />
										</div>

										<div class="mb-3">
											<label class="form-label">Subtitle:</label>
											<form:input path="subtitle" type="text" class="form-control" />
										</div>

										<div class="mb-3">
											<label class="form-label">Description:</label>
											<form:textarea path="description" class="form-control"
												rows="4" />
										</div>

										<div class="mb-3 col-12">
											<label for="imageFile" class="form-label">Image:</label> <input
												class="form-control" type="file" id="imageFile"
												name="truongFile" accept=".png, .jpg, .jpeg" />
										</div>

										<div class="col-12 mb-3">
											<img id="imagePreview" alt="preview"
												style="max-height: 250px; display: none;" />
										</div>
									</div>

									<!-- Cột bên phải -->
									<div class="col-md-6">
										<div class="mb-3">
											<label class="form-label">Button Text:</label>
											<form:input path="buttonText" type="text"
												class="form-control" />
										</div>

										<div class="mb-3">
											<label class="form-label">Button Link:</label>
											<form:input path="buttonLink" type="text"
												class="form-control" />
										</div>

										<div class="mb-3">
											<label class="form-label">Order Index:</label>
											<form:input path="orderIndex" type="number"
												class="form-control" />
										</div>

										<div class="mb-3">
											<label class="form-label">Status:</label>
											<form:select path="isActive" class="form-select">
												<form:option value="true">Active</form:option>
												<form:option value="false">Inactive</form:option>
											</form:select>
										</div>
									</div>
								</div>

								<div class="row">
									<div class="col-md-6 mb-4">
										<button type="submit" class="btn btn-primary">Create</button>
										<a href="/admin/slides" class="btn btn-secondary ms-2">Cancel</a>
									</div>
								</div>
							</form:form>
						</div>
					</div>
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<script>
		document.getElementById("imageFile")
				.addEventListener(
						"change",
						function(e) {
							const file = e.target.files[0];
							if (file) {
								const reader = new FileReader();
								reader.onload = function(ev) {
									const img = document
											.getElementById("imagePreview");
									img.src = ev.target.result;
									img.style.display = "block";
								};
								reader.readAsDataURL(file);
							}
						});
	</script>
</body>
</html>
