<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<title>Trang chủ</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>
<style>
#mainNav {
	position: relative;
	z-index: 1050 !important;
}
</style>
</head>
<body>
	<c:if test="${param.logoutSuccess eq 'true'}">
		<div class="alert alert-success alert-dismissible fade show mt-3"
			role="alert">
			Bạn đã đăng xuất thành công!
			<button type="button" class="btn-close" data-bs-dismiss="alert"
				aria-label="Close"></button>
		</div>
	</c:if>
	<div class="row">
		<!-- Header -->
		<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
		<!--header-->
		<!-- Navigation Bar -->
		<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>
		<div id="cartMessage"
			style="display: none; position: fixed; width: 350px; top: 80px; right: 20px; background-color: #4CAF50; color: white; padding: 10px 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.2); z-index: 9999; font-weight: 600;">
		</div>
		<!-- Main Content -->
		<!-- Breadcrumb -->
		<div aria-label="breadcrumb" class="container mt-4"
			style="width: 75%;">
			<ol class="breadcrumb custom-breadcrumb align-items-center">
				<li><a href="#" class="me-1"> <i
						class="fa-solid fa-house-chimney"></i>
				</a> <span class="mx-2 text-secondary">></span></li>

				<li><a href="#" class="text-decoration-none">Sản Phẩm</a></li>

			</ol>
		</div>

		<!-- Sale Banner Section -->
		<section id="sale-banner">
			<div class="container">
				<div class="banner"
					style="background: url(${env}/customer/img/banner.png) center center/cover no-repeat;">
					<div class="overlay"></div>

					<div class="discount-badge">
						<span>56%</span> <span>OFF</span>
					</div>

					<div class="banner-content">
						<small>BEST DEALS</small>
						<h2>Sale of the Month</h2>
						<div id="countdown" class="countdown">00 : 00 : 00 : 00</div>
						<div class="title-countdown">
							<span>Ngày</span> <span>Giờ</span> <span>Phút</span> <span>Giây</span>
						</div>
						<button class="shop-btn">
							Shop Now <i class="fa-solid fa-arrow-right"></i>
						</button>
					</div>
				</div>
			</div>
		</section>

		<!-- Thanh lọc -->
		<section id="product-filter" class="container mt-4"
			style="width: 75%;">
			<!-- Hàng bộ lọc -->
			<form method="get"
				action="${pageContext.request.contextPath}/products">
				<div
					class="d-flex flex-wrap align-items-center justify-content-between gap-3">

					<!-- Bộ lọc chính -->
					<div class="d-flex flex-wrap align-items-center gap-3">
						<select name="category" class="form-select">
							<option value="">Chọn danh mục</option>
							<c:forEach var="cat" items="${categories}">
								<option value="${cat.id}"
									${appliedFilters.category != null && appliedFilters.category == cat.id ? 'selected' : ''}>
									${cat.name}</option>
							</c:forEach>
						</select> <select name="priceRange" class="form-select">
							<option value="">Chọn giá</option>
							<option value="under300"
								${appliedFilters.priceRange == 'under300' ? 'selected' : ''}>Dưới
								300.000₫</option>
							<option value="300to500"
								${appliedFilters.priceRange == '300to500' ? 'selected' : ''}>Từ
								300.000₫ – 500.000₫</option>
							<option value="above500"
								${appliedFilters.priceRange == 'above500' ? 'selected' : ''}>Trên
								500.000₫</option>
						</select> <select name="rating" class="form-select">
							<option value="">Chọn đánh giá</option>
							<option value="5" ${appliedFilters.rating == 5 ? 'selected' : ''}>5
								sao</option>
							<option value="4" ${appliedFilters.rating == 4 ? 'selected' : ''}>4
								sao trở lên</option>
							<option value="3" ${appliedFilters.rating == 3 ? 'selected' : ''}>3
								sao trở lên</option>
						</select>
					</div>

					<!-- Sắp xếp & hiển thị -->
					<div class="d-flex flex-wrap align-items-center gap-2">
						<select name="sort" class="form-select">
							<option value="newest"
								${appliedFilters.sort == 'newest' ? 'selected' : ''}>Mới
								nhất</option>
							<option value="priceAsc"
								${appliedFilters.sort == 'priceAsc' ? 'selected' : ''}>Giá:
								Thấp đến cao</option>
							<option value="priceDesc"
								${appliedFilters.sort == 'priceDesc' ? 'selected' : ''}>Giá:
								Cao đến thấp</option>
							<option value="ratingDesc"
								${appliedFilters.sort == 'ratingDesc' ? 'selected' : ''}>Đánh
								giá cao</option>
						</select>
					</div>

					<button type="submit" class="btn btn-success">Áp dụng</button>
				</div>
			</form>
		</section>
		<hr style="margin-bottom: 35px;">

		<!-- Danh sách sản phẩm -->
		<section id="product-list" class="container mt-5">

			<div class="row g-4 mx-auto" style="width: 85%;">
				<c:forEach var="product" items="${products}">
					<div class="col-lg-3 col-md-4 col-sm-6">
						<div
							class="card product-card border-0 shadow-sm h-100 position-relative d-flex flex-column">
							<!-- Ảnh sản phẩm -->
							<img src="${env}/resources/images/product/${product.avatar}"
								alt="${product.name}">

							<!-- Thông tin sản phẩm -->
							<div class="product-info">
								<div class="product-left">
									<a href="${env}/products/detail/${product.id}"
										class="text-decoration-none name-product-goc">
										${product.name} </a>
									<div class="price-rating" style="width: 80px;">
										<span class="price-product"><fmt:formatNumber
												value="${product.price}" type="number" minFractionDigits="0" />
											₫</span> <span class="rating-product">★★★★★</span>
									</div>


								</div>

								<form class="addToCartForm"
									action="${env}/products/add-product-to-cart/${product.id}"
									method="post">
									<input type="hidden" name="${_csrf.parameterName}"
										value="${_csrf.token}" /> <input type="hidden"
										name="redirectUrl" value="${pageContext.request.requestURI}" />
									<button class="add-to-cart">
										<i class="fas fa-shopping-cart"></i>
									</button>
								</form>

							</div>
						</div>
					</div>
				</c:forEach>
			</div>


			<!-- Phân trang -->
			<nav aria-label="Page navigation example">
				<ul class="pagination justify-content-center">

					<!-- Prev -->
					<c:if test="${currentPage > 1}">
						<li class="page-item"><a class="page-link"
							href="?page=${currentPage - 1}"> <i
								class="fa-solid fa-arrow-left"></i>
						</a></li>
					</c:if>

					<!-- Page numbers -->
					<c:forEach begin="1" end="${totalPages}" var="i">
						<li class="page-item ${i == currentPage ? 'active' : ''}"><a
							class="page-link" href="?page=${i}">${i}</a></li>
					</c:forEach>

					<!-- Next -->
					<c:if test="${currentPage < totalPages}">
						<li class="page-item"><a class="page-link"
							href="?page=${currentPage + 1}"> <i
								class="fa-solid fa-arrow-right"></i>
						</a></li>
					</c:if>

				</ul>
			</nav>
		</section>


		<!-- Footer -->

		<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>


	</div>
	<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
</body>
</html>
