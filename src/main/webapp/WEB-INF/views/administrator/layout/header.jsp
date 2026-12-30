<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="vi_VN" />
<nav class="sb-topnav navbar navbar-expand vs-topbar px-2">
    <!-- Brand -->
    <a class="navbar-brand ps-3" href="/admin">
        <span class="vs-brand-icon"><i class="fas fa-leaf"></i></span>
        <span>Vegetable Admin</span>
    </a>
    <!-- Sidebar Toggle -->
    <button class="btn btn-link btn-sm order-1 order-lg-0 me-3" id="sidebarToggle" type="button" title="Thu gọn menu">
        <i class="fas fa-bars fa-lg"></i>
    </button>

    <!-- Right Quick Actions -->
    <div class="ms-auto d-flex align-items-center gap-2 me-2">
        <a href="/home" target="_blank" class="btn btn-outline-success btn-sm d-none d-sm-inline-flex align-items-center gap-1 rounded-pill px-3">
            <i class="fas fa-external-link-alt"></i> Xem Website
        </a>

        <ul class="navbar-nav ms-2">
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" id="navbarDropdown" href="#"
                   role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    <span class="d-none d-md-inline fw-semibold small text-dark">
                        <c:out value="${not empty sessionScope.fullName ? sessionScope.fullName : 'Quản trị viên'}" />
                    </span>
                    <span class="rounded-circle bg-success bg-opacity-10 text-success d-inline-flex align-items-center justify-content-center"
                          style="width:34px;height:34px;">
                        <i class="fas fa-user-shield"></i>
                    </span>
                </a>
                <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0" aria-labelledby="navbarDropdown">
                    <li class="px-3 py-2 border-bottom">
                        <div class="fw-semibold small"><c:out value="${not empty sessionScope.fullName ? sessionScope.fullName : 'Admin'}" /></div>
                        <div class="text-muted" style="font-size:0.75rem;"><c:out value="${sessionScope.email}" /></div>
                    </li>
                    <li><a class="dropdown-item py-2" href="/admin"><i class="fas fa-gauge-high me-2 text-muted"></i>Dashboard</a></li>
                    <li><a class="dropdown-item py-2" href="/home"><i class="fas fa-store me-2 text-muted"></i>Trang chủ cửa hàng</a></li>
                    <li><hr class="dropdown-divider my-1" /></li>
                    <li>
                        <form method="post" action="/auth/logout" class="m-0">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                            <button type="submit" class="dropdown-item text-danger py-2">
                                <i class="fas fa-sign-out-alt me-2"></i>Đăng xuất
                            </button>
                        </form>
                    </li>
                </ul>
            </li>
        </ul>
    </div>
</nav>
