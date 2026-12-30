<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quản Lý Tin Tức - Vegetable Shop Admin</title>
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
                            <h1 class="vs-page-title">Quản Lý Tin Tức &amp; Bài Viết</h1>
                            <p class="vs-page-subtitle">Đăng bài viết, mẹo chọn rau củ sạch và thông tin khuyến mãi</p>
                        </div>
                        <a href="/admin/news/create" class="btn btn-vs-primary rounded-pill px-4">
                            <i class="fas fa-plus me-1"></i> Thêm bài viết
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">
                            <i class="fas fa-check-circle me-2"></i>${successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/news" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-md-5">
                                <label class="form-label small fw-semibold text-muted mb-1">Tìm theo tiêu đề / tác giả</label>
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm" placeholder="Nhập từ khóa..." />
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold text-muted mb-1">Trạng thái</label>
                                <select name="status" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="true" ${status == true ? 'selected' : ''}>Hiển thị</option>
                                    <option value="false" ${status == false ? 'selected' : ''}>Đang ẩn</option>
                                </select>
                            </div>
                            <div class="col-md-4 d-flex gap-2">
                                <button type="submit" class="btn btn-vs-primary btn-sm px-4"><i class="fas fa-search me-1"></i> Lọc</button>
                                <a href="/admin/news" class="btn btn-outline-secondary btn-sm"><i class="fas fa-rotate-left"></i></a>
                            </div>
                        </form>
                    </div>

                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Bài viết</th>
                                        <th>Tác giả</th>
                                        <th>Ngày đăng</th>
                                        <th class="text-center">Lượt xem</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="item" items="${newsList}">
                                        <tr>
                                            <td class="text-muted fw-semibold">#${item.id}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <c:choose>
                                                        <c:when test="${not empty item.thumbnail}">
                                                            <img src="${env}/resources/images/news/${item.thumbnail}" alt="${item.title}" class="vs-thumb"
                                                                 onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="vs-thumb d-flex align-items-center justify-content-center text-muted">
                                                                <i class="fas fa-newspaper"></i>
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <div>
                                                        <div class="fw-semibold text-truncate" style="max-width:300px;">${item.title}</div>
                                                        <div class="small text-muted text-truncate" style="max-width:300px;">${item.summary}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="small">${item.author}</td>
                                            <td class="small text-muted">${item.publishedAt != null ? item.publishedAt.toString().replace('T', ' ') : ''}</td>
                                            <td class="text-center"><span class="vs-badge vs-badge-info">${item.viewCount}</span></td>
                                            <td class="text-center">
                                                <a href="/admin/news/toggle-status/${item.id}" class="text-decoration-none">
                                                    <c:choose>
                                                        <c:when test="${item.status}">
                                                            <span class="vs-badge vs-badge-success"><i class="fas fa-eye"></i> Hiển thị</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="vs-badge vs-badge-secondary"><i class="fas fa-eye-slash"></i> Ẩn</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </a>
                                            </td>
                                            <td class="text-end text-nowrap">
                                                <a href="/news/${item.id}" target="_blank" class="btn btn-outline-success vs-action-btn" title="Xem trên web">
                                                    <i class="fas fa-external-link-alt"></i>
                                                </a>
                                                <a href="/admin/news/update/${item.id}" class="btn btn-outline-warning vs-action-btn mx-1" title="Sửa">
                                                    <i class="fas fa-pen"></i>
                                                </a>
                                                <a href="/admin/news/delete/${item.id}" class="btn btn-outline-danger vs-action-btn"
                                                   onclick="return confirm('Xác nhận xóa bài viết này?')" title="Xóa">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty newsList}">
                                        <tr><td colspan="7" class="text-center text-muted py-5">Chưa có bài viết tin tức nào.</td></tr>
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
