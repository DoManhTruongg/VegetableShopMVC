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
<meta name="description" content="" />
<meta name="author" content="" />
<title>User - SB Admin</title>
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
					<h1 class="mt-4">Update User ${id}</h1>
				</div>
				<div class="container mt-5">
					<div class="row">
						<div class="col-md-10 col-12 mx-auto">

							<form:form method="post" action="/admin/users/update"
								modelAttribute="updateUser" enctype="multipart/form-data">
								<div class="row">
									<!-- Cột bên trái -->
									<div class="col-md-6">
										<div class="mb-3" style="display: none;">
											<label class="form-label">ID:</label>
											<form:input type="text" class="form-control" path="id" />
										</div>
										<div class="mb-3">
											<c:set var="errorFullName">
												<form:errors path="fullName" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Full Name:</label>
											<form:input type="text"
												class="form-control ${not empty errorFullName ? 'is-invalid' : '' }"
												path="fullName" />
											${errorFullName }
										</div>
										<div class="mb-3">
											<label class="form-label">Phone number:</label>
											<form:input type="text" class="form-control" path="phone" />
										</div>
										<div class="mb-3 col-12 col-md-6">
											<label for="avatarFile" class="form-label">Avatar:</label> <input
												class="form-control" type="file" id="avatarFile"
												accept=".png, .jpg, .jpeg" name="truongFile" />
										</div>

									</div>

									<!-- Cột bên phải -->
									<div class="col-md-6">
										<div class="mb-3">
											<label class="form-label">Email:</label>
											<form:input type="text" class="form-control" path="email"
												disabled="true" />
											<form:hidden path="email" />
										</div>
										<div class="mb-3">
											<label class="form-label">Address:</label>
											<form:input type="text" class="form-control" path="address" />
										</div>
										<div class=" col-12 mb-3">
											<img style="max-height: 250px; display: none;"
												alt="avatar preview" id="avatarPreview" />
										</div>
									</div>
								</div>

								<div class="row">
									<div class="col-md-6 mb-4 ">
										<button type="submit" class="btn btn-primary">Update</button>
									</div>
								</div>
							</form:form>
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
