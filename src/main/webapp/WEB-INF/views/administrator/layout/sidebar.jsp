<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<div id="layoutSidenav_nav">
    <nav class="sb-sidenav accordion sb-sidenav-dark vs-sidebar" id="sidenavAccordion">
        <div class="sb-sidenav-menu">
            <div class="nav">
                <div class="sb-sidenav-menu-heading">Tổng quan</div>
                <a class="nav-link ${activeMenu == 'dashboard' ? 'active' : ''}" href="/admin">
                    <div class="sb-nav-link-icon"><i class="fas fa-tachometer-alt"></i></div>
                    Dashboard
                </a>

                <div class="sb-sidenav-menu-heading">Quản lý bán hàng</div>
                <a class="nav-link ${activeMenu == 'orders' ? 'active' : ''}" href="/admin/orders">
                    <div class="sb-nav-link-icon"><i class="fas fa-shopping-bag"></i></div>
                    Đơn hàng
                </a>

                <a class="nav-link ${activeMenu == 'products' ? 'active' : ''}" href="/admin/products">
                    <div class="sb-nav-link-icon"><i class="fas fa-carrot"></i></div>
                    Sản phẩm
                </a>

                <a class="nav-link ${activeMenu == 'categories' ? 'active' : ''}" href="/admin/categories">
                    <div class="sb-nav-link-icon"><i class="fas fa-tags"></i></div>
                    Danh mục
                </a>

                <a class="nav-link collapsed" href="#" data-bs-toggle="collapse"
                   data-bs-target="#collapseHighlights" aria-expanded="false" aria-controls="collapseHighlights">
                    <div class="sb-nav-link-icon"><i class="fas fa-star"></i></div>
                    Sản phẩm nổi bật
                    <div class="sb-sidenav-collapse-arrow"><i class="fas fa-angle-down"></i></div>
                </a>
                <div class="collapse" id="collapseHighlights" data-bs-parent="#sidenavAccordion">
                    <nav class="sb-sidenav-menu-nested nav">
                        <a class="nav-link" href="/admin/products/highlights/featured">Featured Products</a>
                        <a class="nav-link" href="/admin/products/highlights/hot-deals">Hot Deals</a>
                        <a class="nav-link" href="/admin/products/highlights/best-sellers">Best Sellers</a>
                        <a class="nav-link" href="/admin/products/highlights/top-rated">Top Rated</a>
                        <a class="nav-link" href="/admin/products/highlights/top-categories">Top Categories</a>
                        <a class="nav-link" href="/admin/products/highlights/related">Related Products</a>
                    </nav>
                </div>

                <a class="nav-link ${activeMenu == 'vouchers' ? 'active' : ''}" href="/admin/vouchers">
                    <div class="sb-nav-link-icon"><i class="fas fa-ticket-alt"></i></div>
                    Voucher giảm giá
                </a>

                <div class="sb-sidenav-menu-heading">Người dùng &amp; Nội dung</div>
                <a class="nav-link ${activeMenu == 'users' ? 'active' : ''}" href="/admin/users">
                    <div class="sb-nav-link-icon"><i class="fas fa-users"></i></div>
                    Người dùng
                </a>

                <a class="nav-link ${activeMenu == 'news' ? 'active' : ''}" href="/admin/news">
                    <div class="sb-nav-link-icon"><i class="fas fa-newspaper"></i></div>
                    Tin tức &amp; Bài viết
                </a>

                <a class="nav-link ${activeMenu == 'slides' ? 'active' : ''}" href="/admin/slides">
                    <div class="sb-nav-link-icon"><i class="fas fa-images"></i></div>
                    Slides Banner
                </a>
            </div>
        </div>

        <div class="sb-sidenav-footer">
            <div class="small text-muted">Đăng nhập với:</div>
            <div class="fw-semibold text-white small text-truncate">
                <c:out value="${not empty sessionScope.fullName ? sessionScope.fullName : 'Vegetable Shop Admin'}" />
            </div>
        </div>
    </nav>
</div>
