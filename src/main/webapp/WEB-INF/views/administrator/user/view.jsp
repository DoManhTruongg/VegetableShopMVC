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
					<h1 class="mt-4">View User ${id }</h1>
					<ol class="breadcrumb mb-4">
					</ol>
				</div>

				<div class="card mb-3 mx-auto" style="max-width: 540px;">
					<div class="row g-0">
						<!-- Cột ảnh -->
						<div class="col-md-4">
							<img src="${env}/resources/images/avatar/${user.avatar}" 
         						alt="Avatar" width="100%" height="100%" >
						</div>

						<!-- Cột nội dung -->
						<div class="col-md-8">
							<div class="card-header">ID: ${id }</div>
							<ul class="list-group list-group-flush">
								<li class="list-group-item"> Full Name : ${user.fullName }</li>
								<li class="list-group-item">Email : ${user.email }</li>
								<li class="list-group-item">Address: ${user.address }</li>
								<li class="list-group-item">Phone Number: ${user.phone }</li>
								<li class="list-group-item">Role: ${user.role.name }</li>
							</ul>
						</div>
					</div>
				</div>
				<div class = "d-flex justify-content-center align-items-center" style = "display: block; margin-top: 20px;">
					<a href ="/admin/users" class="btn btn-success">Back</a>
				</div>
			
			</main>
			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
			<!-- end Footer -->
		</div>
	</div>
	
</body>
</html>
