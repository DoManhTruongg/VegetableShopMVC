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
						<div class="col-md-10 col-12 mx-auto">
							<h3>Create a Product</h3>
							<hr />
							<form:form method="post" action="/admin/products/create"
								modelAttribute="newProduct" enctype="multipart/form-data">
								<div class="row">
									<!-- Cột bên trái -->
									<div class="col-md-6">
										<div class="mb-3">
										<c:set var="errorName">
												<form:errors path="name" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Name: </label>
											<form:input type="text" class="form-control ${not empty errorName ? 'is-invalid' : '' }" path="name" />
											${errorName }
										</div>
										<div class="mb-3">
											<c:set var="errorPrice">
												<form:errors path="price" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Price: </label>
											<form:input type="price" class="form-control ${not empty errorPrice ? 'is-invalid' : '' }" path="price" />
											${errorPrice }
										</div>
										<div class="mb-3">
											<c:set var="errorCostPrice">
												<form:errors path="costPrice" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Cost Price: </label>
											<form:input type="price" class="form-control ${not empty errorCostPrice ? 'is-invalid' : '' }" path="costPrice" />
											${errorCostPrice }
										</div>
										
										<div class="mb-3 col-12 col-md-6">
											<label for="avatarFile" class="form-label">Avatar:</label> <input
												class="form-control" type="file" id="avatarFile"
												accept=".png, .jpg, .jpeg" name="truongFile" />
										</div>
									</div>

									<!-- Cột bên phải -->
									<div class="col-md-6">
										<c:set var="errorQuantity">
												<form:errors path="quantity" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Quantity: </label>
											<form:input type="number" class="form-control ${not empty errorQuantity ? 'is-invalid' : '' }" path="quantity" />
											${errorQuantity }
										<div class="mb-3">
										<c:set var="errorShortDesc">
												<form:errors path="shortDesc" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Short Description: </label>
											<form:input type="text" class="form-control ${not empty errorShortDesc ? 'is-invalid' : '' }" path="shortDesc" />
											${errorShortDesc }
											
										</div>
										<div class="mb-3">
											<c:set var="errorDetailDesc">
												<form:errors path="detailDesc" cssClass="invalid-feedback" />
											</c:set>
											<label class="form-label">Detail Description </label>
											<form:input type="text" class="form-control ${not empty errorDetailDesc ? 'is-invalid' : '' }" path="detailDesc" />
											${errorDetailDesc }
										</div>
										
										<div class="mb-3">
											<label class="form-label">Status:</label>
											<form:select class="form-select" path="status">
												<form:option value="1">True</form:option>
												<form:option value="0">False</form:option>
											</form:select>
										</div>
										<div class=" col-12 mb-3">
											<img style="max-height: 250px; display: none;"
												alt="avatar preview" id="avatarPreview" />
										</div>
										
									</div>
								</div>

								<div class="row">
									<div class="col-md-6 mb-4 ">
										<button type="submit" class="btn btn-primary">Create</button>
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
