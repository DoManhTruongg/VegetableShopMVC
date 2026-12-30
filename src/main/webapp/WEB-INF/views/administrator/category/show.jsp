<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quản Lý Danh Mục - Vegetable Shop Admin</title>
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
                            <h1 class="vs-page-title">Quản Lý Danh Mục</h1>
                            <p class="vs-page-subtitle">Phân nhóm sản phẩm rau củ quả trên website</p>
                        </div>
                        <a href="/admin/categories/create" class="btn btn-vs-primary rounded-pill px-4">
                            <i class="fas fa-plus me-1"></i> Thêm danh mục
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">${successMessage}<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger vs-alert alert-dismissible fade show">${errorMessage}<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
                    </c:if>

                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/categories" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-md-5">
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm" placeholder="Tìm theo tên hoặc mô tả danh mục..." />
                            </div>
                            <div class="col-md-3 d-flex gap-2">
                                <button type="submit" class="btn btn-vs-primary btn-sm px-3"><i class="fas fa-search me-1"></i> Tìm kiếm</button>
                                <a href="/admin/categories" class="btn btn-outline-secondary btn-sm"><i class="fas fa-rotate-left"></i></a>
                            </div>
                        </form>
                    </div>

                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Tên danh mục</th>
                                        <th>Mô tả</th>
                                        <th>Danh mục cha</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="cat" items="${categories}">
                                        <tr>
                                            <td class="text-muted fw-semibold">#${cat.id}</td>
                                            <td class="fw-semibold">${cat.name}</td>
                                            <td class="text-muted small">${cat.description}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${cat.parent != null}">
                                                        <span class="vs-badge vs-badge-secondary">${cat.parent.name}</span>
                                                    </c:when>
                                                    <c:otherwise><span class="text-muted small">—</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end">
                                                <a href="/admin/categories/update/${cat.id}" class="btn btn-outline-warning vs-action-btn me-1"><i class="fas fa-pen"></i></a>
                                                <a href="/admin/categories/delete/${cat.id}" class="btn btn-outline-danger vs-action-btn"
                                                   onclick="return confirm('Xóa danh mục ${cat.name}?')"><i class="fas fa-trash"></i></a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty categories}">
                                        <tr><td colspan="5" class="text-center text-muted py-5">Chưa có danh mục nào.</td></tr>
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
