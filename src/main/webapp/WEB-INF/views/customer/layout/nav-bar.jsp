<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark vs-navbar py-2">
    <div class="vs-content-container d-flex flex-wrap align-items-center justify-content-between">
        <div class="collapse navbar-collapse" id="mainNavCollapse">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 gap-lg-2 menu">
                <li class="nav-item"><a class="nav-link fw-medium" href="/home">Trang chủ</a></li>
                <li class="nav-item"><a class="nav-link fw-medium" href="/products">Sản phẩm</a></li>
                <li class="nav-item"><a class="nav-link fw-medium" href="/news">Tin tức</a></li>
                <li class="nav-item"><a class="nav-link fw-medium" href="/vouchers">Voucher</a></li>
                <li class="nav-item"><a class="nav-link fw-medium" href="/home/contact">Liên hệ</a></li>
            </ul>
        </div>

        <div class="cart d-flex align-items-center text-white position-relative ms-auto">
            <a href="/products/cart" class="position-relative me-2 text-decoration-none d-inline-flex align-items-center">
                <img src="${env}/customer/img/Cart.png" alt="Giỏ hàng" style="width: 24px;">
                <span id="cartBadge"
                      class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"
                      style="font-size: 10px; min-width: 18px; height: 18px; display: flex; align-items: center; justify-content: center;">
                    <c:out value="${sessionScope.sum != null ? sessionScope.sum : 0}" />
                </span>
            </a>
            <div class="vr mx-2 d-none d-sm-block opacity-50"></div>
            <div class="cart-info d-none d-sm-block lh-sm">
                <small class="text-white-50" style="font-size: 0.72rem;">Giỏ hàng</small><br>
                <strong class="small"><span id="cartCount"><c:out value="${sessionScope.sum != null ? sessionScope.sum : 0}" /></span> SP</strong>
            </div>
        </div>
    </div>
</nav>
