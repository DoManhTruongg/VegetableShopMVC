<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
</head>
<body>
<header
	class="container d-flex justify-content-between align-items-center px-4">
	<!-- Bên trái -->
	<div class="d-flex align-items-center">
		<img src="${env}/customer/img/logoVegetable-Shop.png" alt="Thương hiệu"
			class="logo-vegetable">
	</div>
	<button class="hamburger d-none" id="hamburger-btn">
		<span></span> <span></span> <span></span>
	</button>

	<!-- Giữa: Thanh tìm kiếm -->
	<form class="d-flex align-items-center t-search" style="width: 495px;">
		<div class="position-relative d-inline-block">
			<i
				class="fa-solid fa-magnifying-glass text-secondary position-absolute"
				style="left: 15px; top: 35%; transform: translateY(-50%);"></i> <input
				type="search" class="form-control rounded-pill ps-5"
				style="width: 495px;" placeholder="Tìm kiếm sản phẩm..."
				aria-label="Search">

			<button
				class="btn px-4 rounded-pill position-absolute end-0 translate-middle-y"
				type="submit" style="background-color: #00d307; color: #fff; height: 50px; top: 35%;">
				Tìm Kiếm</button>
		</div>
	</form>

	<!-- Bên phải -->
	<div class="d-flex align-items-center p-4">
		<c:if test="${not empty pageContext.request.userPrincipal}">
			<!-- Dropdown User -->
			<div class="dropdown">
				<a href="#" id="dropdownMenuLink"
					data-bs-toggle="dropdown" aria-expanded="false"> <i
					class="fas fa-user fa-lg" style = "font-size: 35px; color: rgb(0, 215, 0);"></i>
				</a>

				<ul class="dropdown-menu dropdown-menu-end p-4"
					aria-labelledby="dropdownMenuLink"
					style="min-width: 250px; z-index: 2000; transform: translateX(80px);">
					<li class="d-flex align-items-center flex-column"><img
						src="${env}/resources/images/avatar/${sessionScope.avatar}"
						style="width: 100px; height: 100px; border-radius: 50%; object-fit: cover;">
						<div class="text-center my-3 fw-semibold">
							<c:out value="${sessionScope.fullName}" />
						</div></li>
					<li><a class="dropdown-item" href="#">Quản lý tài khoản</a></li>
					<li><a class="dropdown-item" href="/order/history">Lịch sử mua hàng</a></li>
					<li><hr class="dropdown-divider"></li>
					<li>
						<form method="post" action="/auth/logout">
							<input type="hidden" name="${_csrf.parameterName}"
								value="${_csrf.token}" />

							<button class="dropdown-item text-danger">Đăng xuất</button>
						</form>
					</li>

				</ul>
			</div>
		</c:if>
		<c:if test="${empty pageContext.request.userPrincipal}">
			<a href="/auth/login" class="btn btn-green" style = "margin-top: -20px;"> <i
				class="fa-solid fa-right-to-bracket me-1"></i> Đăng nhập
			</a>
		</c:if>
	</div>
</header>
</body>