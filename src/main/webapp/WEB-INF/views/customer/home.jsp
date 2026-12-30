<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="utf-8" />
                <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                <title>Trang chủ - Vegetable Shop</title>
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
            </head>

            <body>
                <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
                <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

                <c:if test="${param.logoutSuccess eq 'true'}">
                    <div class="container mt-3">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="fa-solid fa-circle-check me-2"></i>Bạn đã đăng xuất thành công!
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </div>
                </c:if>

                <!-- Toast notification -->
                <div id="cartMessage"
                    style="display: none; position: fixed; max-width: 340px; top: 80px; right: 20px; background-color: #00B207; color: white; padding: 12px 20px; border-radius: 10px; box-shadow: 0 6px 20px rgba(0,0,0,0.18); z-index: 9999; font-weight: 600;">
                </div>

                <main>
                    <!-- Hero Banner Slider -->
                    <section class="vs-home-hero py-4">
                        <div class="vs-content-container">
                            <div class="hero-slider">
                                <c:forEach var="slide" items="${slides}" varStatus="loop">
                                    <div>
                                        <div class="hero-slide-card">
                                            <div
                                                class="row align-items-center g-4 ${loop.index % 2 != 0 ? 'flex-lg-row-reverse' : ''}">
                                                <div class="col-lg-6">
                                                    <p class="text-uppercase fw-semibold small mb-2"
                                                        style="color: #00B207; letter-spacing: 0.05em;">
                                                        <c:out value="${slide.subtitle}" />
                                                    </p>
                                                    <h1 class="hero-slide-title mb-3">
                                                        <c:out value="${slide.title}" />
                                                    </h1>
                                                    <p class="fs-5 fw-semibold mb-2" style="color: #e8590c;">
                                                        <c:out value="${slide.description}" />
                                                    </p>
                                                    <p class="text-muted small mb-4">Miễn phí giao hàng toàn nội thành
                                                        cho đơn hàng tươi sạch mỗi ngày.</p>
                                                    <a href="/products" class="btn btn-lg px-4 rounded-pill fw-semibold"
                                                        style="background-color: #00B207; color: #fff;">
                                                        <c:out
                                                            value="${not empty slide.buttonText ? slide.buttonText : 'Mua ngay'}" />
                                                        <i class="fa-solid fa-arrow-right ms-2"></i>
                                                    </a>
                                                </div>
                                                <div class="col-lg-6 text-center">
                                                    <img src="${env}/resources/images/slide/${slide.imageUrl}"
                                                        class="hero-slide-img img-fluid" alt="${slide.title}"
                                                        onerror="this.src='${env}/customer/img/banner.png'">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </section>

                    <!-- Service Highlights Bar -->
                    <section class="py-3">
                        <div class="vs-content-container">
                            <div class="bg-white rounded-4 border shadow-sm p-3 p-md-4">
                                <div class="row g-3 text-center">
                                    <div class="col-lg-3 col-6">
                                        <i class="fa-solid fa-truck-fast fs-3 mb-2" style="color: #00B207;"></i>
                                        <h6 class="fw-bold mb-1">Giao hàng miễn phí</h6>
                                        <p class="text-muted small mb-0">Miễn phí vận chuyển nội thành.</p>
                                    </div>
                                    <div class="col-lg-3 col-6">
                                        <i class="fa-solid fa-headset fs-3 mb-2" style="color: #00B207;"></i>
                                        <h6 class="fw-bold mb-1">Hỗ trợ 24/7</h6>
                                        <p class="text-muted small mb-0">Tư vấn nhanh chóng, tận tâm.</p>
                                    </div>
                                    <div class="col-lg-3 col-6">
                                        <i class="fa-solid fa-shield-halved fs-3 mb-2" style="color: #00B207;"></i>
                                        <h6 class="fw-bold mb-1">Thanh toán an toàn</h6>
                                        <p class="text-muted small mb-0">Bảo mật 100% thông tin đơn hàng.</p>
                                    </div>
                                    <div class="col-lg-3 col-6">
                                        <i class="fa-solid fa-rotate-left fs-3 mb-2" style="color: #00B207;"></i>
                                        <h6 class="fw-bold mb-1">Đổi trả dễ dàng</h6>
                                        <p class="text-muted small mb-0">Cam kết tươi ngon, hoàn tiền nếu lỗi.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Featured Products -->
                    <section class="vs-featured-section">
                        <div class="vs-content-container">
                            <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                                <div>
                                    <h2 class="fw-bold mb-1">Sản phẩm nổi bật</h2>
                                    <div style="width:64px;height:4px;background:#00B207;border-radius:4px;"></div>
                                </div>
                                <a href="/products" class="text-success fw-semibold text-decoration-none">
                                    Xem tất cả <i class="fa-solid fa-arrow-right ms-1"></i>
                                </a>
                            </div>

                            <div class="swiper mySwiper">
                                <div class="swiper-wrapper">
                                    <c:forEach var="p" items="${featuredProducts}">
                                        <div class="swiper-slide">
                                            <div class="vs-product-card">
                                                <a href="${env}/products/detail/${p.id}">
                                                    <img src="${env}/resources/images/product/${p.avatar}"
                                                        alt="${p.name}" class="vs-product-card-img"
                                                        onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                                </a>
                                                <div class="vs-product-card-body">
                                                    <div class="overflow-hidden">
                                                        <a href="${env}/products/detail/${p.id}"
                                                            class="vs-product-card-title">${p.name}</a>
                                                        <p class="vs-product-card-price">
                                                            <fmt:formatNumber value="${p.price}" type="number"
                                                                minFractionDigits="0" /> ₫
                                                        </p>
                                                        <div class="small text-warning">★★★★★</div>
                                                    </div>
                                                    <form class="addToCartForm"
                                                        action="${env}/products/add-product-to-cart/${p.id}"
                                                        method="post">
                                                        <input type="hidden" name="${_csrf.parameterName}"
                                                            value="${_csrf.token}" />
                                                        <button class="vs-cart-circle-btn" type="submit"
                                                            title="Thêm vào giỏ">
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

                    <!-- Mini Product Columns + Side Sale Banner -->
                    <section class="vs-hot-deals">
                        <div class="vs-content-container">
                            <div class="row g-4">
                                <!-- Hot Deals -->
                                <div class="col-lg-3 col-md-6">
                                    <h5 class="fw-bold mb-3 pb-2 border-bottom">Ưu đãi nóng</h5>
                                    <c:forEach var="p" items="${hotDeals}">
                                        <div class="vs-mini-card">
                                            <a href="${env}/products/detail/${p.id}">
                                                <img src="${env}/resources/images/product/${p.avatar}" alt="${p.name}"
                                                    class="vs-mini-card-img"
                                                    onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                            </a>
                                            <div class="vs-mini-card-info">
                                                <a href="${env}/products/detail/${p.id}"
                                                    class="vs-product-card-title small">${p.name}</a>
                                                <div class="fw-bold text-success small mt-1">
                                                    <fmt:formatNumber value="${p.price}" type="number"
                                                        minFractionDigits="0" /> ₫
                                                </div>
                                                <div class="d-flex align-items-center gap-2 mt-2">
                                                    <form class="addToCartForm m-0"
                                                        action="${env}/products/add-product-to-cart/${p.id}"
                                                        method="post">
                                                        <input type="hidden" name="${_csrf.parameterName}"
                                                            value="${_csrf.token}" />
                                                        <button
                                                            class="btn btn-sm btn-outline-success rounded-circle p-0"
                                                            style="width:28px;height:28px;" type="submit"
                                                            title="Thêm vào giỏ">
                                                            <i class="fas fa-shopping-cart fa-xs"></i>
                                                        </button>
                                                    </form>
                                                    <a href="${env}/products/detail/${p.id}"
                                                        class="btn btn-sm btn-outline-secondary rounded-circle p-0 d-inline-flex align-items-center justify-content-center"
                                                        style="width:28px;height:28px;" title="Xem chi tiết">
                                                        <i class="far fa-eye fa-xs"></i>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>

                                <!-- Best Sellers -->
                                <div class="col-lg-3 col-md-6">
                                    <h5 class="fw-bold mb-3 pb-2 border-bottom">Sản phẩm bán chạy</h5>
                                    <c:forEach var="p" items="${bestSeller}">
                                        <div class="vs-mini-card">
                                            <a href="${env}/products/detail/${p.id}">
                                                <img src="${env}/resources/images/product/${p.avatar}" alt="${p.name}"
                                                    class="vs-mini-card-img"
                                                    onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                            </a>
                                            <div class="vs-mini-card-info">
                                                <a href="${env}/products/detail/${p.id}"
                                                    class="vs-product-card-title small">${p.name}</a>
                                                <div class="fw-bold text-success small mt-1">
                                                    <fmt:formatNumber value="${p.price}" type="number"
                                                        minFractionDigits="0" /> ₫
                                                </div>
                                                <div class="d-flex align-items-center gap-2 mt-2">
                                                    <form class="addToCartForm m-0"
                                                        action="${env}/products/add-product-to-cart/${p.id}"
                                                        method="post">
                                                        <input type="hidden" name="${_csrf.parameterName}"
                                                            value="${_csrf.token}" />
                                                        <button
                                                            class="btn btn-sm btn-outline-success rounded-circle p-0"
                                                            style="width:28px;height:28px;" type="submit"
                                                            title="Thêm vào giỏ">
                                                            <i class="fas fa-shopping-cart fa-xs"></i>
                                                        </button>
                                                    </form>
                                                    <a href="${env}/products/detail/${p.id}"
                                                        class="btn btn-sm btn-outline-secondary rounded-circle p-0 d-inline-flex align-items-center justify-content-center"
                                                        style="width:28px;height:28px;" title="Xem chi tiết">
                                                        <i class="far fa-eye fa-xs"></i>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>

                                <!-- Top Rated -->
                                <div class="col-lg-3 col-md-6">
                                    <h5 class="fw-bold mb-3 pb-2 border-bottom">Được đánh giá cao</h5>
                                    <c:forEach var="p" items="${topRated}">
                                        <div class="vs-mini-card">
                                            <a href="${env}/products/detail/${p.id}">
                                                <img src="${env}/resources/images/product/${p.avatar}" alt="${p.name}"
                                                    class="vs-mini-card-img"
                                                    onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                            </a>
                                            <div class="vs-mini-card-info">
                                                <a href="${env}/products/detail/${p.id}"
                                                    class="vs-product-card-title small">${p.name}</a>
                                                <div class="fw-bold text-success small mt-1">
                                                    <fmt:formatNumber value="${p.price}" type="number"
                                                        minFractionDigits="0" /> ₫
                                                </div>
                                                <div class="d-flex align-items-center gap-2 mt-2">
                                                    <form class="addToCartForm m-0"
                                                        action="${env}/products/add-product-to-cart/${p.id}"
                                                        method="post">
                                                        <input type="hidden" name="${_csrf.parameterName}"
                                                            value="${_csrf.token}" />
                                                        <button
                                                            class="btn btn-sm btn-outline-success rounded-circle p-0"
                                                            style="width:28px;height:28px;" type="submit"
                                                            title="Thêm vào giỏ">
                                                            <i class="fas fa-shopping-cart fa-xs"></i>
                                                        </button>
                                                    </form>
                                                    <a href="${env}/products/detail/${p.id}"
                                                        class="btn btn-sm btn-outline-secondary rounded-circle p-0 d-inline-flex align-items-center justify-content-center"
                                                        style="width:28px;height:28px;" title="Xem chi tiết">
                                                        <i class="far fa-eye fa-xs"></i>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>

                                <!-- Side Sale Banner -->
                                <div class="col-lg-3 col-md-6">
                                    <div class="vs-promo-card h-100" style="min-height: 360px;">
                                        <img src="${env}/customer/img/sale.png" alt="Summer Sale">
                                        <div class="vs-promo-overlay justify-content-start pt-5">
                                            <span class="badge bg-light text-success mb-2 px-3 py-1">SUMMER SALE</span>
                                            <h2 class="fw-bold text-white display-6 mb-3">75% OFF</h2>
                                            <a href="/products"
                                                class="btn btn-light text-success fw-bold rounded-pill px-4">
                                                Mua ngay <i class="fa-solid fa-arrow-right ms-1"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Top Category -->
                    <section class="py-5 bg-light">
                        <div class="vs-content-container">
                            <h2 class="text-center fw-bold mb-4">Danh mục hàng đầu</h2>
                            <div class="vs-category-container">
                                <button type="button"
                                    class="btn btn-light rounded-circle shadow-sm border vs-category-nav-btn prev category-prev"
                                    aria-label="Trước">
                                    <i class="fa-solid fa-chevron-left"></i>
                                </button>

                                <div id="categoryWrapper" class="overflow-auto"
                                    style="scroll-behavior: smooth; scrollbar-width: none;">
                                    <div id="categorySlider" class="d-flex flex-nowrap gap-3 py-2">
                                        <c:forEach var="p" items="${topCategoryProducts}">
                                            <a href="/products/detail/${p.id}"
                                                class="category-box text-center border bg-white rounded-3 p-3 text-decoration-none text-dark flex-shrink-0"
                                                style="width: 170px;">
                                                <img src="${env}/resources/images/product/${p.avatar}"
                                                    class="mb-2 rounded"
                                                    style="width: 80px; height: 80px; object-fit: cover;"
                                                    alt="${p.name}"
                                                    onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'" />
                                                <div class="fw-semibold small text-truncate">${p.name}</div>
                                                <div class="text-success fw-bold small mt-1">
                                                    <fmt:formatNumber value="${p.price}" type="number"
                                                        minFractionDigits="0" /> ₫
                                                </div>
                                            </a>
                                        </c:forEach>
                                    </div>
                                </div>

                                <button type="button"
                                    class="btn btn-light rounded-circle shadow-sm border vs-category-nav-btn next category-next"
                                    aria-label="Sau">
                                    <i class="fa-solid fa-chevron-right"></i>
                                </button>
                            </div>
                        </div>
                    </section>

                    <!-- Promo Banners (Responsive 3-col grid, no overflow or distortion) -->
                    <section class="py-5">
                        <div class="vs-content-container">
                            <div class="row g-4">
                                <div class="col-lg-4 col-md-6">
                                    <div class="vs-promo-card">
                                        <img src="${env}/customer/img/bestDeals.png" alt="Sale of the Month">
                                        <div class="vs-promo-overlay">
                                            <span class="text-white-50 text-uppercase small fw-semibold">Best
                                                Deals</span>
                                            <h3 class="fw-bold text-white mt-1">Sale of The Month</h3>
                                            <p class="fw-semibold fs-5 mb-3" style="color: #ffd500;">Ưu đãi mỗi tuần</p>
                                            <a href="/products"
                                                class="btn btn-light text-success fw-bold rounded-pill px-4 mt-auto">
                                                Khám phá <i class="fa-solid fa-arrow-right ms-1"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-md-6">
                                    <div class="vs-promo-card">
                                        <img src="${env}/customer/img/fatree.png" alt="Fresh Organic">
                                        <div class="vs-promo-overlay">
                                            <span class="text-white-50 text-uppercase small fw-semibold">Voucher Đặc
                                                Biệt</span>
                                            <h3 class="fw-bold text-white mt-1">Săn Mã Giảm Giá</h3>
                                            <p class="fw-semibold fs-5 mb-3" style="color: #ffe066;">Tiết kiệm mỗi đơn
                                                hàng</p>
                                            <a href="/vouchers"
                                                class="btn btn-light text-success fw-bold rounded-pill px-4 mt-auto">
                                                Lấy voucher <i class="fa-solid fa-ticket ms-1"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-md-12">
                                    <div class="vs-promo-card">
                                        <img src="${env}/customer/img/summersale.png" alt="100% Fresh Fruit">
                                        <div class="vs-promo-overlay">
                                            <span class="text-white-50 text-uppercase small fw-semibold">Summer
                                                Sale</span>
                                            <h3 class="fw-bold text-white mt-1">100% Fresh Fruit</h3>
                                            <span class="badge bg-dark text-warning px-3 py-2 mb-3">Up To 64% OFF</span>
                                            <a href="/products"
                                                class="btn btn-light text-success fw-bold rounded-pill px-4 mt-auto">
                                                Mua ngay <i class="fa-solid fa-arrow-right ms-1"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Latest News Section -->
                    <c:if test="${not empty latestNews}">
                        <section class="py-5 bg-light">
                            <div class="vs-content-container">
                                <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-4">
                                    <div>
                                        <h2 class="fw-bold mb-1">Tin tức &amp; Cẩm nang</h2>
                                        <div style="width:64px;height:4px;background:#00B207;border-radius:4px;"></div>
                                    </div>
                                    <a href="/news" class="text-success fw-semibold text-decoration-none">
                                        Xem tất cả bài viết <i class="fa-solid fa-arrow-right ms-1"></i>
                                    </a>
                                </div>
                                <div class="row g-4">
                                    <c:forEach var="n" items="${latestNews}">
                                        <div class="col-lg-4 col-md-6">
                                            <article
                                                class="card news-card border-0 shadow-sm h-100 rounded-3 overflow-hidden">
                                                <a href="/news/${n.id}">
                                                    <img src="${env}/resources/images/news/${n.thumbnail}"
                                                        alt="${n.title}"
                                                        style="width:100%;height:190px;object-fit:cover;"
                                                        onerror="this.src='${env}/customer/img/banner.png'">
                                                </a>
                                                <div class="card-body d-flex flex-column">
                                                    <div class="small text-muted mb-2">
                                                        <i class="fa-regular fa-calendar text-success me-1"></i>
                                                        ${n.publishedAt != null ? n.publishedAt.toString().substring(0,
                                                        10) : ''}
                                                    </div>
                                                    <h6 class="fw-bold mb-2">
                                                        <a href="/news/${n.id}"
                                                            class="text-dark text-decoration-none">${n.title}</a>
                                                    </h6>
                                                    <p class="small text-muted flex-grow-1 mb-2">${n.summary}</p>
                                                    <a href="/news/${n.id}"
                                                        class="small fw-semibold text-success text-decoration-none">
                                                        Đọc tiếp <i class="fa-solid fa-arrow-right ms-1"></i>
                                                    </a>
                                                </div>
                                            </article>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </section>
                    </c:if>

                    <!-- Client Testimonial -->
                    <section class="testimonial py-5">
                        <div class="vs-content-container position-relative">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h2 class="fw-bold mb-0">Khách hàng nói gì về chúng tôi</h2>
                                <div class="d-flex gap-2">
                                    <button type="button" class="btn btn-outline-success rounded-circle prev-arrow"
                                        style="width:40px;height:40px;" aria-label="Trước">
                                        <i class="fa-solid fa-arrow-left"></i>
                                    </button>
                                    <button type="button" class="btn btn-outline-success rounded-circle next-arrow"
                                        style="width:40px;height:40px;" aria-label="Sau">
                                        <i class="fa-solid fa-arrow-right"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="testimonial-slider">
                                <div class="testimonial-item">
                                    <i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
                                    <p>Dịch vụ tuyệt vời và đội ngũ hỗ trợ tận tâm. Tôi hoàn toàn hài lòng với chất
                                        lượng sản phẩm và giao hàng nhanh chóng.</p>
                                    <div class="customer">
                                        <img src="${env}/customer/img/avatar/anhdd.jpg" alt="Khách hàng"
                                            onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                        <div class="customer-info">
                                            <h6 class="mb-0 fw-bold">Đỗ Mạnh Trường</h6>
                                            <small class="text-muted">Khách hàng</small>
                                            <div class="stars"><i class="fa-solid fa-star"></i><i
                                                    class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i
                                                    class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="testimonial-item">
                                    <i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
                                    <p>Giao diện dễ sử dụng và rất trực quan. Tôi có thể tìm thấy mọi loại rau củ sạch
                                        mình cần chỉ trong vài cú nhấp chuột.</p>
                                    <div class="customer">
                                        <img src="${env}/customer/img/avatar/catba.jpg" alt="Khách hàng"
                                            onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                        <div class="customer-info">
                                            <h6 class="mb-0 fw-bold">Mạnh Trường</h6>
                                            <small class="text-muted">Khách hàng</small>
                                            <div class="stars"><i class="fa-solid fa-star"></i><i
                                                    class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i
                                                    class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="testimonial-item">
                                    <i class="fa-solid fa-quote-left" style="color: #00c90766;"></i>
                                    <p>Sản phẩm rất đáng tiền, rau tươi ngon mỗi ngày. Chắc chắn tôi sẽ tiếp tục ủng hộ
                                        cửa hàng lâu dài.</p>
                                    <div class="customer">
                                        <img src="${env}/customer/img/avatar/chitay.jpg" alt="Khách hàng"
                                            onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                        <div class="customer-info">
                                            <h6 class="mb-0 fw-bold">Đỗ Trường</h6>
                                            <small class="text-muted">Khách hàng</small>
                                            <div class="stars"><i class="fa-solid fa-star"></i><i
                                                    class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i
                                                    class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>
                </main>

                <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
                <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
            </body>

            </html>