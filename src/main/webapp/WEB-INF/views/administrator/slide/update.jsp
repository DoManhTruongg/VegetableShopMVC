<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<title>Update Slide - Admin</title>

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
					<h1 class="mt-4">Update Slide ${id}</h1>
				</div>

				<div class="container mt-5">
					<div class="row">
						<div class="col-md-10 col-12 mx-auto">

							<form:form method="post" action="/admin/slides/update"
								modelAttribute="updateSlide" enctype="multipart/form-data">

								<div class="row">
									<!-- Left Column -->
									<div class="col-md-6">
										<div class="mb-3" style="display: none;">
											<label class="form-label">ID:</label>
											<form:input type="text" class="form-control" path="id" />
										</div>

										<div class="mb-3">
											<label class="form-label">Title:</label>
											<form:input type="text" class="form-control" path="title" />
										</div>

										<div class="mb-3">
											<label class="form-label">Subtitle:</label>
											<form:input type="text" class="form-control" path="subtitle" />
										</div>

										<div class="mb-3">
											<label class="form-label">Button Text:</label>
											<form:input type="text" class="form-control"
												path="buttonText" />
										</div>

										<div class="mb-3">
											<label class="form-label">Button Link:</label>
											<form:input type="text" class="form-control"
												path="buttonLink" />
										</div>
									</div>

									<!-- Right Column -->
									<div class="col-md-6">
										<div class="mb-3">
											<label class="form-label">Order Index:</label>
											<form:input type="number" class="form-control"
												path="orderIndex" />
										</div>

										<div class="mb-3">
											<label class="form-label">Status:</label>
											<form:select class="form-select" path="isActive">
												<form:option value="true">Active</form:option>
												<form:option value="false">Inactive</form:option>
											</form:select>
										</div>

										<div class="mb-3">
											<label for="imageFile" class="form-label">Image:</label> <input
												class="form-control" type="file" id="imageFile"
												accept=".png, .jpg, .jpeg" name="truongFile" />
										</div>

										<div class="col-12 mb-3">
											<img id="imagePreview" alt="preview"
												style="max-height: 250px; display: none;" />
										</div>
									</div>
								</div>

								<div class="row">
									<div class="col-md-6 mb-4">
										<button type="submit" class="btn btn-primary">Save</button>
									</div>
								</div>
							</form:form>
						</div>
					</div>
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>

			<script>
				document.getElementById("imageFile").addEventListener(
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
		</div>
	</div>
</body>
</html>
