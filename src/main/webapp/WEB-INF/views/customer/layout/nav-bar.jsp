<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

			<body>
				<!-- Navigation Bar -->
				<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
					<div class="container" style="width: 75%;">

						<!-- Menu trái -->
						<ul class="navbar-nav mb-2 mb-lg-0 menu">
							<li class="nav-item"><a class="nav-link" href="/home">Trang
									chủ</a></li>

							<!-- SHOP DROPDOWN -->
							<li class="nav-item dropdown position-relative"><a class="nav-link" href="/products"> Sản
									phẩm </a>
							</li>
							<li class="nav-item"><a class="nav-link" href="/home/404">Tin tức</a></li>
							<li class="nav-item"><a class="nav-link" href="/home/404">Thông tin về chúng tôi</a></li>
							<li class="nav-item"><a class="nav-link" href="/home/contact">Liên hệ</a></li>
						</ul>
						<!-- Giỏ hàng -->
						<div class="cart d-flex align-items-center text-white position-relative">
							<!-- Ảnh giỏ hàng -->
							<a href="/products/cart" class="position-relative me-3"> <img
									src="${env}/customer/img/Cart.png" alt="Giỏ hàng" style="width: 22px;">
								<!-- Badge hiển thị số lượng --> <span id="cartBadge"
									class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"
									style="font-size: 10px; min-width: 18px; height: 18px; display: flex; align-items: center; justify-content: center;">
									<c:out value="${sessionScope.sum != null ? sessionScope.sum : 0}" />
								</span>
							</a>
							<div class="vr me-3"></div>

							<div class="cart-info">
								<small>Shopping cart:</small><br> <strong><span id="cartCount">
										<c:out value="${sessionScope.sum != null ? sessionScope.sum : 0}" />
									</span>
									Đơn</strong>
							</div>
						</div>

					</div>
				</nav>
			</body>