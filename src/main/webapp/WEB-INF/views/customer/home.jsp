<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
			<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

				<!DOCTYPE html>
				<html lang="vi">

				<head>
					<meta charset="utf-8" />
					<meta http-equiv="X-UA-Compatible" content="IE=edge" />
					<title>Trang chủ</title>
					<meta name="viewport" content="width=device-width, initial-scale=1.0">
					<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>
				</head>

				<body>
					<c:if test="${param.logoutSuccess eq 'true'}">
						<div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
							Bạn đã đăng xuất thành công!
							<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
						</div>
					</c:if>
					<div class="row">
						<!-- Header -->
						<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
						<!--header-->
						<!-- Navigation Bar -->
						<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>
						<!-- Thông báo nổi -->
						<div id="cartMessage"
							style="display: none; position: fixed; width: 350px; top: 80px; right: 20px; background-color: #4CAF50; color: white; padding: 10px 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.2); z-index: 9999; font-weight: 600;">
						</div>
						<!-- Main Content -->
						<section class="container py-5">
							<div class="hero-slider">
								<c:forEach var="slide" items="${slides}" varStatus="loop">
									<div class="container bg-light-green rounded-3 overflow-hidden px-5 py-4 mb-4">
										<div class="row align-items-center 
                            <c:if test='${loop.index % 2 != 0}'>flex-row-reverse</c:if>">
											<!-- Text -->
											<div class="col-md-6 text-slider">
												<p class="mb-2"
													style="font-size: 14px; font-weight: 500; color: #20B526;">
													${slide.subtitle}</p>
												<h1 class="fw-semibold mb-3"
													style="font-size: 60px; color: #002E03; line-height: 1.2;">
													${slide.title}</h1>
												<p class="mb-4"
													style="font-size: 20px; color: #f43b08; font-weight: 600;">
													${slide.description}</p>
												<p class="mb-4"
													style="font-size: 14px; font-weight: 400; color: #808080;">Free
													ship toàn bộ trong nội thành.</p>
												<a href="/products" class="btn btn-lg px-4 rounded-pill fw-semibold"
													style="background-color: #00B207; color: #fff;">
													${slide.buttonText} <i class="fa-solid fa-arrow-right ms-2"></i>
												</a>
											</div>
											<!-- Image -->
											<div class="col-md-6 text-center">
												<img src="${env}/resources/images/slide/${slide.imageUrl}"
													class="img-fluid" alt="${slide.title}">
											</div>
										</div>
									</div>
								</c:forEach>
							</div>
						</section>

						<section class="service-bar-wrapper py-5">
							<div class="service-bar">
								<div class="row text-center">
									<div class="col-md-3 service-item">
										<i class="fa-solid fa-truck-fast fs-3 mb-2"></i>
										<h6 class="fw-semibold mb-1 title-service">Giao hàng miễn phí</h6>
										<p class="text-muted small detail-title-service">Miễn phí vận
											chuyển cho tất cả đơn hàng của bạn.</p>
									</div>
									<div class="col-md-3 service-item">
										<i class="fa-solid fa-headset fs-3 mb-2"></i>
										<h6 class="fw-semibold mb-1 title-service">Hỗ trợ khách hàng
											24/7</h6>
										<p class="text-muted  detail-title-service">Truy cập ngay lập
											tức vào Hỗ trợ.</p>
									</div>
									<div class="col-md-3 service-item">
										<i class="fa-solid fa-lock fs-3 mb-2"></i>
										<h6 class="fw-semibold mb-1 title-service">Thanh toán 100% an
											toàn</h6>
										<p class="text-muted  detail-title-service ">Chúng tôi đảm bảo
											tiền của bạn được an toàn.</p>
									</div>
									<div class="col-md-3 service-item">
										<i class="fa-solid fa-box-open fs-3 mb-2"></i>
										<h6 class="fw-semibold mb-1 title-service">Cam kết hoàn tiền</h6>
										<p class="text-muted detail-title-service">Bảo đảm hoàn tiền
											trong 30 ngày.</p>
									</div>
								</div>
							</div>
						</section>


						<!-- Featured Products -->
						<section class="featured-section">
							<div class="container section-wrapper">
								<h2 class="section-title">Sản phẩm nổi bật</h2>
								<div class="progress-bar-underline"></div>

								<div class="swiper mySwiper mx-auto" style="width: 80%;">
									<div class="swiper-wrapper">
										<c:forEach var="p" items="${featuredProducts}">
											<div class="swiper-slide" style="width: 350px;">
												<div class="product-card" style="width: 400px;">
													<img src="${env}/resources/images/product/${p.avatar}"
														alt="${p.name}">
													<div
														class="product-info d-flex justify-content-between align-items-center mt-2">
														<div>
															<a href="${env}/products/detail/${p.id}"
																class="text-decoration-none name-product"> ${p.name}
															</a>
															<p class="price-product">
																<fmt:formatNumber value="${p.price}" type="number"
																	minFractionDigits="0" />
																₫
															</p>
															<div class="rating-product">★★★★★</div>
														</div>
														<form class="addToCartForm"
															action="${env}/products/add-product-to-cart/${p.id}"
															method="post">
															<input type="hidden" name="${_csrf.parameterName}"
																value="${_csrf.token}" /> <input type="hidden"
																name="redirectUrl"
																value="${pageContext.request.requestURI}" />
															<button class="btn btn-light add-to-cart">
																<i class="fas fa-shopping-cart"></i>
															</button>
														</form>

													</div>
												</div>
											</div>
										</c:forEach>
									</div>
								</div>
							</div>
						</section>

						<!-- ==== MINI PRODUCT SECTION ==== -->
						<section class="hot-deals-section mx-auto py-5" style="width: 75%; margin-top: 290px;">
							<div class="container">
								<div class="row g-3">

									<!-- Hot Deals -->
									<div class="col-lg-3 col-md-6">
										<h5 class="mb-3 fs-5 fw-medium lh-base">Ưu đãi nóng</h5>
										<c:forEach var="p" items="${hotDeals}">
											<div class="mini-product-box mb-3 text-center">
												<img src="${env}/resources/images/product/${p.avatar}" alt="${p.name}"
													class="mini-product-img mb-2">
												<div class="mini-product-info p-2">
													<a href="${env}/products/detail/${p.id}"
														class="text-decoration-none name-product"> ${p.name} </a>
													<p class="mini-price mb-1">
														<fmt:formatNumber value="${p.price}" type="number"
															minFractionDigits="0" />
														₫
													</p>
													<div class="mini-rating mb-2">★★★★★</div>
													<div class="mini-icons">
														<form class="addToCartForm"
															action="${env}/products/add-product-to-cart/${p.id}"
															method="post">
															<input type="hidden" name="${_csrf.parameterName}"
																value="${_csrf.token}" /> <input type="hidden"
																name="redirectUrl"
																value="${pageContext.request.requestURI}" />
															<button
																style="border: none !important; background-color: #ffffff !important;">
																<i class="fas fa-shopping-cart"></i>
															</button>
														</form>
														<a href=""><i class="far fa-eye"></i></a>
													</div>
												</div>
											</div>
										</c:forEach>
									</div>

									<!-- Best Seller -->
									<div class="col-lg-3 col-md-6">
										<h5 class="mb-3 fs-5 fw-medium lh-base">Sản phẩm bán chạy </h5>
										<c:forEach var="p" items="${bestSeller}">
											<div class="mini-product-box mb-3 text-center">
												<img src="${env}/resources/images/product/${p.avatar}" alt="${p.name}"
													class="mini-product-img mb-2">
												<div class="mini-product-info p-2">
													<a href="${env}/products/detail/${p.id}"
														class="text-decoration-none name-product"> ${p.name} </a>
													<p class="mini-price mb-1">
														<fmt:formatNumber value="${p.price}" type="number"
															minFractionDigits="0" />
														₫
													</p>
													<div class="mini-rating mb-2">★★★★★</div>
													<div class="mini-icons">
														<form class="addToCartForm"
															action="${env}/products/add-product-to-cart/${p.id}"
															method="post">
															<input type="hidden" name="${_csrf.parameterName}"
																value="${_csrf.token}" /> <input type="hidden"
																name="redirectUrl"
																value="${pageContext.request.requestURI}" />
															<button
																style="border: none !important; background-color: #ffffff !important;">
																<i class="fas fa-shopping-cart"></i>
															</button>
														</form>

														<a href=""><i class="far fa-eye"></i></a>
													</div>

												</div>
											</div>
										</c:forEach>
									</div>

									<!-- Top Rated -->
									<div class="col-lg-3 col-md-6">
										<h5 class="mb-3 fs-5 fw-medium lh-base">Được đánh giá cao</h5>
										<c:forEach var="p" items="${topRated}">
											<div class="mini-product-box mb-3 text-center">
												<img src="${env}/resources/images/product/${p.avatar}" alt="${p.name}"
													class="mini-product-img mb-2">
												<div class="mini-product-info p-2">
													<a href="${env}/products/detail/${p.id}"
														class="text-decoration-none name-product"> ${p.name} </a>
													<p class="mini-price mb-1">
														<fmt:formatNumber value="${p.price}" type="number"
															minFractionDigits="0" />
														₫
													</p>
													<div class="mini-rating mb-2">★★★★★</div>
													<div class="mini-icons">
														<form class="addToCartForm"
															action="${env}/products/add-product-to-cart/${p.id}"
															method="post">
															<input type="hidden" name="${_csrf.parameterName}"
																value="${_csrf.token}" /> <input type="hidden"
																name="redirectUrl"
																value="${pageContext.request.requestURI}" />
															<button
																style="border: none !important; background-color: #ffffff !important;">
																<i class="fas fa-shopping-cart"></i>
															</button>
														</form>
														<a href="/products/detail/${p.id }"><i
																class="far fa-eye"></i></a>
													</div>
												</div>
											</div>
										</c:forEach>
									</div>

									<!-- Sale Banner -->
									<div class="col-lg-3 col-md-6" style="height: 415px;">
										<div class="sale-banner position-relative text-center rounded overflow-hidden">
											<img src="${env}/customer/img/sale.png" alt="Sale"
												style="object-fit: cover; height: 415px;">
											<div class="sale-text translate-middlex">
												<h4 class="summer-sale fw-bold" style="color: #545454;">SUMMER
													SALE</h4>
												<h2 class="fw-semibold fs-2" style="line-height: 120%; color: #00B207;">
													75% OFF</h2>
												<button class="btn mt-3 fw-bold" style="background-color: #ffffff;">
													<a href="/products"
														style="text-decoration: none; color: #1ce922; font-size: 14px;">Tham
														gia →</a>
												</button>
											</div>
										</div>
									</div>

								</div>
							</div>
						</section>


						<!-- Top Category -->
						<section class="top-category container my-4">
							<h3 class="text-center fw-bolder mb-5"
								style="font-size: 40px; line-height: 120%; color: #1A1A1A;">
								Danh mục hàng đầu</h3>

							<div class="position-relative mx-auto" style="width: 80%;">
								<!-- Nút trái -->
								<button class="btn btn-light rounded-circle shadow translate-middle-y z-3 category-prev"
									style="width: 40px; height: 40px; position: absolute; top: 50%; left: -50px;">
									<i class="fa-solid fa-chevron-left"></i>
								</button>

								<div id="categoryWrapper" class="overflow-auto" style="scroll-behavior: smooth;">
									<div id="categorySlider" class="d-flex flex-nowrap gap-3 px-3">

										<c:forEach var="p" items="${topCategoryProducts}">
											<div class="category-box text-center border rounded-3 p-3">
												<img src="${env}/resources/images/product/${p.avatar}"
													class="img-category-box mb-2" width="60" alt="${p.name}" /> <a
													href="/products/detail/${p.id }"
													class="mb-1 name-category-box text-decoration-none">${p.name}</a>
												<p class="text-muted small mb-0 price-category-box">
													<fmt:formatNumber value="${p.price}" type="number"
														minFractionDigits="0" />
													₫
												</p>

											</div>
										</c:forEach>

									</div>
								</div>

								<!-- Nút phải -->
								<button class="btn btn-light rounded-circle shadow translate-middle-y z-3 category-next"
									style="width: 40px; height: 40px; position: absolute; top: 50%; right: -70px;">
									<i class="fa-solid fa-chevron-right"></i>
								</button>
							</div>
						</section>


						<!--PROMO SECTION-->
						<section class="promo-section py-5">
							<div class="container">
								<div class="row justify-content-center">

									<!-- Banner 1 -->
									<div class="col-lg-3 col-md-6" style="height: 415px; width: 380px;">
										<div
											class="promo-banner promo-banner-1 position-relative text-center rounded overflow-hidden">
											<img src="${env}/customer/img/bestDeals.png" alt="Sale"
												style="object-fit: cover; height: 415px;">
											<div class="promo-text-1 translate-middlex">
												<h4 class="fw-bold" style="color: #fff; font-size: 30px;">Sale
													of The Month</h4>
												<h2 class="fw-semibold fs-3" style="line-height: 120%; color: #ffd500;">
													Best deals</h2>
												<button class="btn mt-3 fw-bold rounded-pill"
													style="background-color: #ffffff !important;">
													<a href="/products"
														style="text-decoration: none; color: #00b207; font-size: 14px; line-height: 120%;">Tham
														gia <i class="fa-solid fa-arrow-right"></i>
													</a>
												</button>
											</div>
										</div>
									</div>

									<!-- Banner 2 -->
									<div class="col-lg-3 col-md-6" style="height: 415px; width: 380px;">
										<div
											class="promo-banner promo-banner-2 position-relative text-center rounded overflow-hidden">
											<img src="${env}/customer/img/fatree.png" alt="Sale" class="w-100"
												style="object-fit: cover; height: 415px; transform: scale(1.8);">
											<div class="promo-text-2 translate-middlex">
												<h4 class="fw-bold" style="color: #fff; font-size: 30px;">Low-Fat
													Meat</h4>
												<h2 class="fw-semibold fs-3"
													style="line-height: 120%; color: #f26100; margin-top: 10px;">
													85% Fat Tree</h2>
												<button class="btn mt-3 fw-bold rounded-pill"
													style="background-color: #ffffff !important;">
													<a href="/products"
														style="text-decoration: none; color: #ff9900; font-size: 14px; line-height: 120%;">Tham
														gia <i class="fa-solid fa-arrow-right"></i>
													</a>
												</button>
											</div>
										</div>
									</div>

									<!-- Banner 3 -->
									<div class="col-lg-3 col-md-6" style="height: 415px; width: 380px;">
										<div
											class="promo-banner promo-banner-3 position-relative text-center rounded overflow-hidden">
											<img src="${env}/customer/img/summersale.png" alt="Sale" class="w-100"
												style="object-fit: cover; height: 415px; transform: scale(2.0);">
											<div class="promo-text-3 translate-middlex" style="text-align: center;">
												<h4 class="fw-bold"
													style="line-height: 150%; font-size: 30px; color: #000400;">100%
													Fresh Fruit</h4>
												<div class="d-flex">
													<p class="fw-normal d-flex">
														<span
															style="line-height: 150%; font-size: 16px; color: #000400; margin-top: 3px; margin-left: 40px;">Up
															To</span>
													<div class="btn"
														style="color: #FCC900; background-color: #1A1A1A; width: 100px; height: 39px; margin-left: 10px;">
														64% OFF</div>
													</p>
												</div>

												<button class="btn mt-3 fw-bold rounded-pill"
													style="background-color: #ffffff !important;">
													<a href="/products"
														style="text-decoration: none; color: #1ce922; font-size: 14px; line-height: 120%;">Tham
														gia <i class="fa-solid fa-arrow-right"></i>
													</a>
												</button>
											</div>
										</div>
									</div>

								</div>
							</div>
						</section>

						<!--reviews-->
						<section class="testimonial">
							<div class="container position-relative">
								<h2 class="text-start fw-semibold" style="font-size: 40px; line-height: 120%;">Client
									Testimonial
								</h2>

								<!-- Slider -->
								<div class="testimonial-slider">
									<!-- Card 1 -->
									<div class="testimonial-item">
										<i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
										<p>Dịch vụ tuyệt vời và đội ngũ hỗ trợ tận tâm. Tôi hoàn toàn
											hài lòng với trải nghiệm mà cửa hàng mang lại, từ chất lượng sản
											phẩm đến giao hàng nhanh chóng.</p>
										<div class="customer">
											<img src="${env}/customer/img/avatar/anhdd.jpg" alt="">
											<div class="customer-info">
												<h6 class="mb-0 fw-bold">Đỗ Mạnh Trường</h6>
												<small class="text-muted">Khách hàng</small>
												<div class="stars">
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i>
												</div>
											</div>
										</div>
									</div>

									<!-- Card 2 -->
									<div class="testimonial-item">
										<i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
										<p>Giao diện dễ sử dụng và rất trực quan. Tôi có thể tìm thấy
											mọi thứ mình cần chỉ trong vài cú nhấp chuột.</p>
										<div class="customer">
											<img src="${env}/customer/img/avatar/catba.jpg" alt="">
											<div class="customer-info">
												<h6 class="mb-0 fw-bold">Mạnh Trường</h6>
												<small class="text-muted">Khách hàng</small>
												<div class="stars">
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i>
												</div>
											</div>
										</div>
									</div>

									<!-- Card 3 -->
									<div class="testimonial-item">
										<i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
										<p>Sản phẩm rất đáng tiền, chất lượng vượt xa mong đợi. Tôi sẽ
											tiếp tục ủng hộ trong tương lai vì mọi thứ đều được chăm chút kỹ
											lưỡng.</p>
										<div class="customer">
											<img src="${env}/customer/img/avatar/chitay.jpg" alt="">
											<div class="customer-info">
												<h6 class="mb-0 fw-bold">Đỗ Trường</h6>
												<small class="text-muted">Khách hàng</small>
												<div class="stars">
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i>
												</div>
											</div>
										</div>
									</div>
									<!-- Card 4 -->
									<div class="testimonial-item">
										<i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
										<p>Sản phẩm rất đáng tiền, chất lượng vượt xa mong đợi. Tôi sẽ
											tiếp tục ủng hộ trong tương lai vì mọi thứ đều được chăm chút kỹ
											lưỡng.</p>
										<div class="customer">
											<img src="${env}/customer/img/avatar/chitay.jpg" alt="">
											<div class="customer-info">
												<h6 class="mb-0 fw-bold">Đỗ Trường</h6>
												<small class="text-muted">Khách hàng</small>
												<div class="stars">
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i> <i class="fa-solid fa-star"></i>
													<i class="fa-solid fa-star"></i>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
							<!-- Navigation -->
							<div class="testimonial-navigation">
								<button class="custom-arrow prev-arrow">
									<i class="fa-solid fa-arrow-left"></i>
								</button>
								<button class="custom-arrow next-arrow">
									<i class="fa-solid fa-arrow-right"></i>
								</button>
							</div>
						</section>

						<!-- Footer -->

						<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>


					</div>
					<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
				</body>

				</html>