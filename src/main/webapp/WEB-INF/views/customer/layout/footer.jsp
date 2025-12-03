<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

			<body>
				<footer>
					<!-- Newsletter Section -->
					<div class="bg-light py-5">
						<div class="container">
							<div class="row align-items-center">
								<!-- Left: Logo -->
								<div class="col-lg-3 d-flex align-items-center mb-4 mb-lg-0">
									<i class="fa-solid fa-clover fs-3 me-2" style="color: rgb(0, 215, 0);"></i> <span
										class="fs-4 fw-semibold text-dark">Vegetable Shop</span>
								</div>

								<!-- Center: Newsletter Text -->
								<div class="col-lg-5 text-center mb-4 mb-lg-0">
									<h5 class="fw-bold mb-2" style="font-size: 24px; color: #1A1A1A;">Đăng
										ký nhận bản tin của chúng tôi</h5>
									<p class="mb-0" style="color: #999999; line-height: 150%; font-size: 14px;">
										Nhận ngay những ưu đãi độc quyền và cập nhật sản phẩm mới nhất mỗi
										tuần.</p>
								</div>

								<!-- Right: Form -->
								<div class="col-lg-4">
									<form class="d-flex justify-content-center">
										<div class="input-group" style="position: relative;">
											<input type="email" class="form-control rounded-pill"
												placeholder="Nhập địa chỉ email của bạn" required>
											<button class="btn text-white rounded-pill fw-semibold"
												style="background-color: #00B207; position: absolute; right: 1px; height: 50px;">Đăng
												ký</button>
										</div>
									</form>
								</div>
							</div>
						</div>
					</div>

					<!-- Main Footer Content -->
					<div class="footer-content">
						<div class="container">
							<div class="row">
								<!-- Giới thiệu -->
								<div class="col-md-3 mb-4 px-3">
									<h6 class="fw-semibold mb-3 fs-4">Về Cửa Hàng</h6>
									<p class="mb-3">Chúng tôi cung cấp các sản phẩm rau củ quả tươi
										sạch, đảm bảo chất lượng và an toàn cho sức khỏe của bạn và gia
										đình.</p>
									<div class="d-flex align-items-center mt-2">
										<i class="fa-solid fa-phone text-success me-2"></i> <strong
											class="text-contact me-2">0394.675.785</strong> <span
											class="me-2">hoặc</span> <a href="mailto:altf4truongkk@gmail.com"
											class="text-decoration-none text-contact">
											altf4truongkk@gmail.com </a>
									</div>
								</div>

								<!-- Tài khoản của tôi -->
								<div class="col-md-2 mb-4 px-3">
									<h6 class="fw-semibold mb-3 fs-4">Tài Khoản</h6>
									<ul class="list-unstyled">
										<li><a href="/home/404">Tài khoản của tôi</a></li>
										<li><a href="/order/history">Lịch sử đơn hàng</a></li>
										<li><a href="/products/cart">Giỏ hàng</a></li>
										<li><a href="/home/404">Danh sách yêu thích</a></li>
										<li><a href="/home/404">Cài đặt</a></li>
									</ul>
								</div>

								<!-- Hỗ trợ -->
								<div class="col-md-2 mb-4 px-3">
									<h6 class="fw-semibold mb-3 fs-4">Hỗ Trợ</h6>
									<ul class="list-unstyled">
										<li><a href="/home/contact">Liên hệ</a></li>
										<li><a href="/home/404">Câu hỏi thường gặp</a></li>
										<li><a href="/home/404">Điều khoản & điều kiện</a></li>
										<li><a href="/home/404">Chính sách bảo mật</a></li>
									</ul>
								</div>

								<!-- Thông tin -->
								<div class="col-md-2 mb-4 px-3">
									<h6 class="fw-semibold mb-3 fs-4">Thông Tin</h6>
									<ul class="list-unstyled">
										<li><a href="/home/404">Giới thiệu</a></li>
										<li><a href="/home/404">Cửa hàng</a></li>
										<li><a href="/products">Sản phẩm</a></li>
										<li><a href="/home/404">Chi tiết sản phẩm</a></li>
										<li><a href="/order/history">Theo dõi đơn hàng</a></li>
									</ul>
								</div>

								<!-- Tải ứng dụng -->
								<div class="col-md-3 mb-4 px-3">
									<h6 class="fw-semibold mb-3 fs-4">Tải Ứng Dụng Di Động</h6>
									<div class="app-buttons mb-3">
										<div class="btn btn-download d-flex">
											<img src="${env}/customer/img/Apple-Negative.png" alt="App Store">
											<div>
												<p
													style="font-size: 11px; color: #B3B3B3; font-weight: 500; line-height: 150%;">
													Download
													on the</p>
												<h4
													style="font-size: 16px; color: #ffffff; margin-top: -15px; margin-left: 5px; font-weight: 500; line-height: 150%;">
													Apple
													Store</h4>
											</div>
										</div>
										<div class="btn btn-download d-flex">
											<img src="${env}/customer/img/Icon-google-play.png" alt="Google Play">
											<div>
												<p
													style="font-size: 11px; color: #B3B3B3; font-weight: 500; line-height: 150%;">
													Download
													on the</p>
												<h4
													style="font-size: 16px; color: #ffffff; margin-top: -15px; margin-left: 5px; font-weight: 500; line-height: 150%;">
													Google
													Play</h4>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>


					<div class="footer-bottom py-3" style="background-color: #1A1A1A;">
						<div class="container d-flex justify-content-between align-items-center flex-wrap"
							style="border-top: 1px solid #5d5d5d;">

							<!-- Mạng xã hội -->
							<div class="social-icons mb-2 mt-3">
								<a href="/home/404"><i class="fa-brands fa-facebook-f"></i></a> <a href="/home/404"><i
										class="fa-brands fa-twitter"></i></a> <a href="/home/404"><i
										class="fa-brands fa-pinterest-p"></i></a> <a href="/home/404"><i
										class="fa-brands fa-instagram"></i></a>
							</div>

							<!-- Bản quyền -->
							<p class="m-0 text-light small mt-3">Vegetable Shop © 2025. All
								Rights Reserved</p>

						</div>
					</div>
				</footer>
			</body>