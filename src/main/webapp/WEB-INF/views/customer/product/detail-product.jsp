<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="utf-8">
<title>Chợ Nhà Mình - Vegetable Website</title>
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<meta content="" name="keywords">
<meta content="" name="description">

<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>
</head>

<body>



	<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>


	<!-- Navigation Bar -->
	<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>
	<!-- Single Product Start -->
	<!-- Breadcrumb - Banner -->
	<section
		style="background: url(Img/banner-detail.png) center center/cover no-repeat; height: 120px;">
		<div aria-label="breadcrumb" class="container" style="width: 75%;">
		</div>
	</section>

	<!-- Thông báo nổi -->
	<div id="cartMessage"
		style="display: none; position: fixed; top: 80px; right: 20px; background-color: #4CAF50; color: white; padding: 10px 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.2); z-index: 9999; font-weight: 600;">
	</div>

	<!--Detail-->
	<section class="product-detail-section py-5"
		style="background-color: #fff;">
		<div
			class="container d-flex flex-wrap justify-content-between align-items-start"
			style="gap: 20px;">

			<!-- Bên trái - hình ảnh sản phẩm -->
			<div class="product-images d-flex align-items-start"
				style="width: 40%; gap: 20px;">

				<!-- Ảnh nhỏ bên trái -->
				<div class="thumbnail-list d-flex flex-column gap-2">
					<c:forEach var="img" items="${images}">
						<c:set var="activeClass" value="" />
						<c:if test="${img.isPrimary == 1}">
							<c:set var="activeClass" value="active" />
						</c:if>
						<img src="${env}/resources/images/product/${img.url}"
							data-full="${env}/resources/images/product/${img.url}"
							alt="${img.altText}" class="img-thumbnail thumb ${activeClass}">
					</c:forEach>
				</div>

				<!-- Ảnh lớn bên phải -->
				<div class="main-image">
					<c:choose>
						<c:when test="${not empty product.avatar}">
							<img src="${env}/resources/images/product/${product.avatar}"
								alt="${product.name}"
								class="main-preview img-fluid border rounded" id="mainImage" />
						</c:when>
						<c:otherwise>
							<img src="${env}/resources/images/product/default.png"
								alt="No image" class="main-preview img-fluid border rounded"
								id="mainImage" />
						</c:otherwise>
					</c:choose>
				</div>
			</div>

			<!-- Bên phải - thông tin sản phẩm -->
			<div class="product-info" style="width: 50%; margin-left: 30px;">
				<h2 style="font-size: 36px; font-weight: 700;">${product.name}
				</h2>

				<p>
					<del style="color: #B3B3B3;">
						<fmt:formatNumber value="${product.costPrice}"
							minFractionDigits="0" />
						₫
					</del>
					<span
						style="color: #12dd18; font-size: 32px; font-weight: 500; padding-left: 50px;"><fmt:formatNumber
							value="${product.price}" minFractionDigits="0" />₫</span>
				</p>

				<hr>

				<p>
					<strong>Thương hiệu:</strong> <img
						src="${pageContext.request.contextPath}/customer/img/logoVegetable-Shop.png"
						alt="${brand}"
						style="height: 100px; width: 100px; margin-left: 20px;">
				</p>

				<p>${product.shortDesc}</p>

				<div
					class="d-flex align-items-center justify-content-between gap-3 my-3">
					<div class="quantity-control d-flex align-items-center">
						<button class="btn btn-light rounded-circle quantity-btn"
							id="decreaseBtn">−</button>
						<input type="text" id="quantityInput" value="1"
							class="text-center border-0" style="width: 45px;">
						<button class="btn btn-light rounded-circle quantity-btn"
							id="increaseBtn">+</button>
					</div>
					<form class="addToCartForm"
						action="${env}/products/add-product-to-cart/${product.id}"
						method="post" style="width: 300px;">
						<input type="hidden" name="${_csrf.parameterName}"
							value="${_csrf.token}" /> <input type="hidden"
							name="redirectUrl" value="${pageContext.request.requestURI}" />
						<button id="addToCartBtn" class="btn px-4 rounded-pill"
							style="background-color: #05f30d; width: 100%; color: #FFFFFF; line-height: 150%; font-weight: 600; font-size: 20px;">
							Thêm vào giỏ <i class="fas fa-shopping-cart ms-1"></i>
						</button>
					</form>

				</div>
				<hr style="margin-top: 30px; margin-bottom: 50px;">


				<p>
					<span class="label">Danh mục:</span> <span class="value">${product.category.name}</span>
				</p>

				<p>
					<span class="label">Chi tiết:</span> <span class="value">${product.detailDesc}</span>
				</p>

				<!-- Tabs -->

			</div>
	</section>
	<!--Views Decription-->
	<section class="container my-5">
		<!-- Tabs -->
		<ul class="nav nav-tabs mt-4 mx-auto" id="productTab" role="tablist">
			<li class="nav-item"><a class="nav-link active" id="desc-tab"
				data-bs-toggle="tab" href="#desc" role="tab">Mô tả</a></li>
			<li class="nav-item"><a class="nav-link" id="info-tab"
				data-bs-toggle="tab" href="#info" role="tab">Thông tin bổ sung</a></li>
			<li class="nav-item"><a class="nav-link" id="review-tab"
				data-bs-toggle="tab" href="#review" role="tab">Đánh giá của
					khách hàng</a></li>
		</ul>
		<hr style="margin-top: 2px; margin-bottom: 50px;">

		<div class="tab-content mt-5" id="productTabContent">

			<!-- TAB 1: MÔ TẢ -->
			<div class="tab-pane fade show active" id="desc" role="tabpanel">
				<div
					class="row g-4 justify-content-between align-items-start mx-auto"
					style="width: 80%;">

					<!-- Cột trái: mô tả -->
					<div class="col-md-7 desc-text" style="width: 50%;">
						<p>Sản phẩm rau cải xanh tươi ngon, được trồng hoàn toàn theo
							quy trình hữu cơ, không sử dụng thuốc trừ sâu hay phân bón hóa
							học. Rau được thu hoạch và đóng gói trong ngày để đảm bảo độ tươi
							ngon, giữ trọn hương vị tự nhiên và giá trị dinh dưỡng.</p>

						<p>Với màu xanh mướt, lá giòn và vị thanh mát, cải xanh rất
							thích hợp để chế biến các món luộc, xào, nấu canh hoặc ăn kèm với
							lẩu. Đây là lựa chọn hoàn hảo cho những bữa ăn lành mạnh và giàu
							vitamin.</p>

						<ul style="list-style-type: none;" class="list-desc">
							<li><i class="fa-solid fa-circle-check"></i> Cung cấp 100g
								lá tươi sạch mỗi gói.</li>
							<li><i class="fa-solid fa-circle-check"></i> Giàu vitamin A,
								C, K và chất xơ tự nhiên.</li>
							<li><i class="fa-solid fa-circle-check"></i> Không chứa chất
								bảo quản hay phụ gia độc hại.</li>
							<li><i class="fa-solid fa-circle-check"></i> Được trồng và
								thu hoạch tại trang trại đạt chuẩn VietGAP.</li>
						</ul>

						<p>Hãy chọn rau hữu cơ để bảo vệ sức khỏe và góp phần gìn giữ
							môi trường sống xanh sạch hơn.</p>
					</div>

					<!-- Cột phải: hình + khuyến mãi -->
					<div class="col-md-5 text-center">
						<div class="position-relative">
							<img src="${env}/customer/img/Desc.png" class="img-fluid rounded"
								style="height: 250px;" alt="Product Image">
						</div>

						<div class="promo-wrapper">
							<!-- Box 1 -->
							<div class="promo-box">
								<i class="fa-solid fa-tag"></i>
								<div>
									<strong
										style="font-size: 14px; color: #1A1A1A; font-weight: 500; line-height: 150%;">Giảm
										giá 64%</strong><br /> <small
										style="font-size: 12px; font-weight: 400; line-height: 150%;">Tiết
										kiệm ngay 64% khi mua</small>
								</div>
							</div>

							<!-- Box 2 -->
							<div class="promo-box">
								<i class="fa-solid fa-leaf"></i>
								<div>
									<strong
										style="font-size: 14px; color: #1A1A1A; font-weight: 500; line-height: 150%;">100%
										Hữu cơ</strong><br /> <small
										style="font-size: 12px; font-weight: 400; line-height: 150%;">Cam
										kết 100% rau củ hữu cơ</small>
								</div>
							</div>
						</div>
					</div>

				</div>
			</div>

			<!-- TAB 2: THÔNG TIN BỔ SUNG -->
			<div class="tab-pane fade" id="info" role="tabpanel">
				<div
					class="row g-4 justify-content-between align-items-start mx-auto"
					style="width: 80%;">
					<div class="col-md-7">
						<div class="product-info">
							<p>
								<span class="label">Khối lượng:</span> <span class="value">03</span>
							</p>
							<p>
								<span class="label">Màu sắc:</span> <span class="value">Xanh
									lá</span>
							</p>
							<p>
								<span class="label">Loại:</span> <span class="value">Hữu
									cơ</span>
							</p>
							<p>
								<span class="label">Danh mục:</span> <span class="value">Rau
									củ</span>
							</p>
							<p>
								<span class="label">Tình trạng kho:</span> <span class="value">5,413
									sản phẩm</span>
							</p>
							<p>
								<span class="label">Từ khóa:</span> <span class="tags"> <span>Rau
										củ,</span> <span>Lành mạnh,</span> <span>Trung Hoa,</span> <span>Bắp
										cải,</span> <span>Cải xanh</span>
								</span>
							</p>
						</div>
					</div>

					<!-- Cột phải: hình + khuyến mãi -->
					<div class="col-md-5 text-center">
						<div class="position-relative">
							<img src="${env}/customer/img/Desc.png" class="img-fluid rounded"
								style="height: 250px;" alt="Product Image">
						</div>

						<div class="promo-wrapper">
							<!-- Box 1 -->
							<div class="promo-box">
								<i class="fa-solid fa-tag"></i>
								<div>
									<strong
										style="font-size: 14px; color: #1A1A1A; font-weight: 500; line-height: 150%;">Giảm
										giá 64%</strong><br /> <small
										style="font-size: 13px; font-weight: 400; line-height: 150%;">Tiết
										kiệm ngay 64% khi mua</small>
								</div>
							</div>

							<!-- Box 2 -->
							<div class="promo-box">
								<i class="fa-solid fa-leaf"></i>
								<div>
									<strong
										style="font-size: 14px; color: #1A1A1A; font-weight: 500; line-height: 150%;">100%
										Hữu cơ</strong><br /> <small
										style="font-size: 13px; font-weight: 400; line-height: 150%;">Cam
										kết 100% rau củ hữu cơ</small>
								</div>
							</div>
						</div>
					</div>

				</div>
			</div>

			<!-- TAB 3: ĐÁNH GIÁ CỦA KHÁCH HÀNG -->
			<div class="tab-pane fade mx-auto" id="review" role="tabpanel"
				style="width: 80%;">
				<!-- Danh sách đánh giá -->
				<div id="reviews-list">
					<!-- Đánh giá 1 -->
					<div
						class="review-item d-flex justify-content-between align-items-start mb-4 border-bottom pb-3">
						<div class="d-flex align-items-start">
							<img src="${env}/customer/img/avatar/anhdd.jpg"
								alt="Kristin Watson" class="rounded-circle me-3"
								style="width: 50px; height: 50px;">
							<div class="review-content">
								<div class="name fw-bold">Đỗ Mạnh Trường</div>
								<div class="stars text-warning mb-1">
									<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
									<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
									<i class="fa-regular fa-star"></i>
								</div>
								<p class="mb-1">Dịch vụ tuyệt vời, rau rất tươi và sạch!</p>
							</div>
						</div>
						<div class="time text-muted small">2 phút trước</div>
					</div>

					<!-- Đánh giá 2 -->
					<div
						class="review-item d-flex justify-content-between align-items-start mb-4 border-bottom pb-3">
						<div class="d-flex align-items-start">
							<img src="${env}/customer/img/avatar/catba.jpg" alt="Jane Cooper"
								class="rounded-circle me-3" style="width: 50px; height: 50px;">
							<div class="review-content">
								<div class="name fw-bold">Mạnh Trường</div>
								<div class="stars text-warning mb-1">
									<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
									<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
									<i class="fa-solid fa-star-half-stroke"></i>
								</div>
								<p class="mb-1">Rau ngon, đóng gói cẩn thận. Sẽ ủng hộ lần
									sau.</p>
							</div>
						</div>
						<div class="time text-muted small">30 Tháng 4, 2021</div>
					</div>

					<!-- Đánh giá 3 -->
					<div
						class="review-item d-flex justify-content-between align-items-start mb-4 border-bottom pb-3">
						<div class="d-flex align-items-start">
							<img src="${env}/customer/img/avatar/chitay.jpg"
								alt="Jacob Jones" class="rounded-circle me-3"
								style="width: 50px; height: 50px;">
							<div class="review-content">
								<div class="name fw-bold">Đỗ Trường</div>
								<div class="stars text-warning mb-1">
									<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
									<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
									<i class="fa-regular fa-star"></i>
								</div>
								<p class="mb-1">Rau tươi, giao nhanh, giá hợp lý.</p>
							</div>
						</div>
						<div class="time text-muted small">2 phút trước</div>
					</div>

					<!-- Đánh giá 4 -->
					<div
						class="review-item d-flex justify-content-between align-items-start mb-4 border-bottom pb-3">
						<div class="d-flex align-items-start">
							<img src="${env}/customer/img/avatar/chitay.jpg" alt="Devon Lane"
								class="rounded-circle me-3" style="width: 50px; height: 50px;">
							<div class="review-content">
								<div class="name fw-bold">Trường Đỗ</div>
								<div class="stars text-warning mb-1">
									<i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i>
									<i class="fa-solid fa-star"></i><i
										class="fa-solid fa-star-half-stroke"></i> <i
										class="fa-regular fa-star"></i>
								</div>
								<p class="mb-1">Giao hàng nhanh, đóng gói cẩn thận. Rau sạch
									như quảng cáo.</p>
							</div>
						</div>
						<div class="time text-muted small">1 ngày trước</div>
					</div>

					<!-- Đánh giá 5 -->
					<div
						class="review-item d-flex justify-content-between align-items-start mb-4 border-bottom pb-3">
						<div class="d-flex align-items-start">
							<img src="${env}/customer/img/avatar/chitay.jpg" alt="Devon Lane"
								class="rounded-circle me-3" style="width: 50px; height: 50px;">
							<div class="review-content">
								<div class="name fw-bold">Trường Đỗ</div>
								<div class="stars text-warning mb-1">
									<i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i>
									<i class="fa-solid fa-star"></i><i
										class="fa-solid fa-star-half-stroke"></i> <i
										class="fa-regular fa-star"></i>
								</div>
								<p class="mb-1">Giao hàng nhanh, đóng gói cẩn thận. Rau sạch
									như quảng cáo.</p>
							</div>
						</div>
						<div class="time text-muted small">1 ngày trước</div>
					</div>
				</div>

				<!-- Nút xem thêm -->
				<div class="text-center" style="margin-top: 50px !important;">
					<button class="load-more btn px-4"
						style="background-color: #10e71e; color: #FFFFFF; font-weight: 700; font-size: 18px;">
						Xem thêm</button>
				</div>
			</div>
		</div>
	</section>
	<!--Related Products-->
	<section class="related-section py-5">
		<div class="container section-wrapper text-center">
			<h2 class="section-title mb-3">Sản phẩm liên quan</h2>
			<div class="progress-bar-underline mb-4"></div>

			<div class="swiper mySwiper mx-auto" style="width: 85%;">
				<div class="swiper-wrapper">
					<c:forEach var="p" items="${relatedProducts}">
						<div class="swiper-slide" style="width: 320px;">
							<div class="product-card shadow-sm rounded-3 p-2 bg-white">
								<!-- Ảnh sản phẩm -->
								<img src="${env}/resources/images/product/${p.avatar}"
									alt="${p.name}" class="img-fluid rounded-3" />

								<!-- Thông tin sản phẩm -->
								<div class="product-info mt-3 text-start">
									<a href="${env}/products/detail/${p.id}"
										class="d-block text-decoration-none fw-bold name-product text-dark">
										${p.name} </a>

									<!-- ✅ Giá tiền -->
									<p class="price-product text-danger fw-semibold mt-1 mb-2">
										<fmt:formatNumber value="${p.price}" type="number"
											groupingUsed="true" />
										₫
									</p>

									<div class="d-flex justify-content-between align-items-center">
										<div class="rating-product text-warning small">★★★★★</div>
										
										<form class="addToCartForm"
											action="${env}/products/add-product-to-cart/${p.id}"
											method="post">
											<input type="hidden" name="${_csrf.parameterName}"
												value="${_csrf.token}" /> <input type="hidden"
												name="redirectUrl" value="${pageContext.request.requestURI}" />
											<button class="btn btn-outline-secondary btn-sm add-to-cart">
											<i class="fas fa-shopping-cart"></i>
										</button>
										</form>
									</div>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</div>
		</div>
	</section>

	<!-- Footer -->
	<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>


</body>

</html>