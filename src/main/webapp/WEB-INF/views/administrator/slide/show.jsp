<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quản Lý Slides - Vegetable Shop Admin</title>
    <jsp:include page="/WEB-INF/views/administrator/layout/css.jsp" />
</head>
<body class="sb-nav-fixed">
    <jsp:include page="/WEB-INF/views/administrator/layout/header.jsp" />
    <div id="layoutSidenav">
        <jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp" />
        <div id="layoutSidenav_content">
            <main>
                <div class="container-fluid px-3 px-md-4">
                    <div class="vs-page-header">
                        <div>
                            <h1 class="vs-page-title">Quản Lý Slides Banner</h1>
                            <p class="vs-page-subtitle">Banner hiển thị trên trang chủ website</p>
                        </div>
                        <a href="/admin/slides/create" class="btn btn-vs-primary rounded-pill px-4">
                            <i class="fas fa-plus me-1"></i> Thêm slide
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">${successMessage}<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
                    </c:if>

                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/slides" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-md-5">
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm" placeholder="Tìm theo tiêu đề slide..." />
                            </div>
                            <div class="col-md-3 d-flex gap-2">
                                <button type="submit" class="btn btn-vs-primary btn-sm px-3"><i class="fas fa-search me-1"></i> Tìm kiếm</button>
                                <a href="/admin/slides" class="btn btn-outline-secondary btn-sm"><i class="fas fa-rotate-left"></i></a>
                            </div>
                        </form>
                    </div>

                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Ảnh</th>
                                        <th>Tiêu đề</th>
                                        <th class="text-center">Thứ tự</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="slide" items="${slides}">
                                        <tr>
                                            <td class="text-muted fw-semibold">#${slide.id}</td>
                                            <td>
                                                <img src="${env}/resources/images/slide/${slide.imageUrl}" alt="${slide.title}"
                                                     class="rounded border" style="width:90px;height:48px;object-fit:cover;"
                                                     onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                            </td>
                                            <td>
                                                <div class="fw-semibold">${slide.title}</div>
                                                <div class="small text-muted">${slide.subtitle}</div>
                                            </td>
                                            <td class="text-center fw-semibold">${slide.orderIndex}</td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${slide.isActive}">
                                                        <span class="vs-badge vs-badge-success">Hiển thị</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="vs-badge vs-badge-secondary">Ẩn</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end text-nowrap">
                                                <a href="/admin/slides/view/${slide.id}" class="btn btn-outline-success vs-action-btn"><i class="fas fa-eye"></i></a>
                                                <a href="/admin/slides/update/${slide.id}" class="btn btn-outline-warning vs-action-btn mx-1"><i class="fas fa-pen"></i></a>
                                                <a href="/admin/slides/delete/${slide.id}" class="btn btn-outline-danger vs-action-btn"
                                                   onclick="return confirm('Xóa slide #${slide.id}?')"><i class="fas fa-trash"></i></a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty slides}">
                                        <tr><td colspan="6" class="text-center text-muted py-5">Chưa có slide nào.</td></tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                        <jsp:include page="/WEB-INF/views/common/pagination.jsp" />
                    </div>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />
</body>
</html>
