<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>Quản Lý Người Dùng - Vegetable Shop Admin</title>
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
                            <h1 class="vs-page-title">Quản Lý Người Dùng</h1>
                            <p class="vs-page-subtitle">Tìm kiếm, lọc theo vai trò, trạng thái, đơn hàng và sản phẩm đã mua (không tính đơn hủy)</p>
                        </div>
                        <a href="/admin/users/creates" class="btn btn-vs-primary rounded-pill px-4">
                            <i class="fas fa-user-plus me-1"></i> Thêm người dùng
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">
                            <i class="fas fa-check-circle me-2"></i>${successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <!-- Filter Bar -->
                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/users" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-lg-3 col-md-6">
                                <label class="form-label small fw-semibold text-muted mb-1">Tìm theo tên hoặc email</label>
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm"
                                       placeholder="Nhập họ tên hoặc email..." />
                            </div>
                            <div class="col-lg-2 col-md-3">
                                <label class="form-label small fw-semibold text-muted mb-1">Trạng thái</label>
                                <select name="status" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="true" ${status == true ? 'selected' : ''}>Hoạt động</option>
                                    <option value="false" ${status == false ? 'selected' : ''}>Đã khóa</option>
                                </select>
                            </div>
                            <div class="col-lg-1 col-md-3">
                                <label class="form-label small fw-semibold text-muted mb-1">Vai trò</label>
                                <select name="roleId" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <c:forEach var="r" items="${roles}">
                                        <option value="${r.id}" ${roleId == r.id ? 'selected' : ''}>${r.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-lg-2 col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Số đơn đã mua</label>
                                <select name="orderFilter" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="none" ${orderFilter == 'none' ? 'selected' : ''}>Chưa có đơn (0)</option>
                                    <option value="1to5" ${orderFilter == '1to5' ? 'selected' : ''}>1 – 5 đơn</option>
                                    <option value="above5" ${orderFilter == 'above5' ? 'selected' : ''}>Trên 5 đơn</option>
                                    <option value="has_orders" ${orderFilter == 'has_orders' ? 'selected' : ''}>Đã từng mua</option>
                                </select>
                            </div>
                            <div class="col-lg-2 col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Số SP đã mua</label>
                                <select name="itemFilter" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="none" ${itemFilter == 'none' ? 'selected' : ''}>0 sản phẩm</option>
                                    <option value="1to10" ${itemFilter == '1to10' ? 'selected' : ''}>1 – 10 sản phẩm</option>
                                    <option value="above10" ${itemFilter == 'above10' ? 'selected' : ''}>Trên 10 sản phẩm</option>
                                </select>
                            </div>
                            <div class="col-lg-2 col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Sắp xếp theo</label>
                                <select name="sort" class="form-select form-select-sm">
                                    <option value="id_desc" ${sort == 'id_desc' ? 'selected' : ''}>Mới nhất</option>
                                    <option value="items_desc" ${sort == 'items_desc' ? 'selected' : ''}>Mua nhiều SP nhất ↓</option>
                                    <option value="items_asc" ${sort == 'items_asc' ? 'selected' : ''}>Mua ít SP nhất ↑</option>
                                    <option value="orders_desc" ${sort == 'orders_desc' ? 'selected' : ''}>Nhiều đơn nhất ↓</option>
                                    <option value="orders_asc" ${sort == 'orders_asc' ? 'selected' : ''}>Ít đơn nhất ↑</option>
                                </select>
                            </div>
                            <div class="col-12 d-flex justify-content-end gap-2 mt-2">
                                <a href="/admin/users" class="btn btn-outline-secondary btn-sm px-3">
                                    <i class="fas fa-rotate-left me-1"></i> Đặt lại
                                </a>
                                <button type="submit" class="btn btn-vs-primary btn-sm px-4">
                                    <i class="fas fa-magnifying-glass me-1"></i> Lọc người dùng
                                </button>
                            </div>
                        </form>
                    </div>

                    <!-- Users Table -->
                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Người dùng</th>
                                        <th>Vai trò</th>
                                        <th class="text-center">Đơn hợp lệ</th>
                                        <th class="text-center">SP đã mua</th>
                                        <th class="text-end">Tổng chi tiêu</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="dto" items="${users}">
                                        <c:set var="user" value="${dto.user}" />
                                        <tr>
                                            <td class="fw-semibold text-muted">#${user.id}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div class="rounded-circle bg-success bg-opacity-10 text-success d-flex align-items-center justify-content-center fw-bold"
                                                         style="width:38px;height:38px;flex-shrink:0;">
                                                        ${not empty user.fullName ? user.fullName.substring(0, 1).toUpperCase() : 'U'}
                                                    </div>
                                                    <div>
                                                        <div class="fw-semibold">${user.fullName}</div>
                                                        <div class="small text-muted">${user.email}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="vs-badge ${user.role.name == 'ADMIN' ? 'vs-badge-danger' : 'vs-badge-info'}">
                                                    ${user.role.name}
                                                </span>
                                            </td>
                                            <td class="text-center fw-semibold">${dto.orderCount}</td>
                                            <td class="text-center">
                                                <span class="vs-badge ${dto.totalItemsPurchased > 0 ? 'vs-badge-success' : 'vs-badge-secondary'}">
                                                    ${dto.totalItemsPurchased}
                                                </span>
                                            </td>
                                            <td class="text-end fw-semibold text-success">
                                                <fmt:formatNumber value="${dto.totalSpent}" type="number" maxFractionDigits="0" /> ₫
                                            </td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${user.status == null || user.status}">
                                                        <span class="vs-badge vs-badge-success"><i class="fas fa-circle-check"></i> Hoạt động</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="vs-badge vs-badge-danger"><i class="fas fa-lock"></i> Đã khóa</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end text-nowrap">
                                                <a class="btn btn-outline-success vs-action-btn" href="/admin/users/views/${user.id}" title="Xem">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a class="btn btn-outline-warning vs-action-btn mx-1" href="/admin/users/update/${user.id}" title="Sửa">
                                                    <i class="fas fa-pen"></i>
                                                </a>
                                                <a class="btn btn-outline-secondary vs-action-btn me-1" href="/admin/users/toggle-status/${user.id}"
                                                   title="${user.status == null || user.status ? 'Khóa tài khoản' : 'Mở khóa tài khoản'}">
                                                    <i class="fas ${user.status == null || user.status ? 'fa-lock' : 'fa-lock-open'}"></i>
                                                </a>
                                                <button type="button" class="btn btn-outline-danger vs-action-btn"
                                                        data-bs-toggle="modal" data-bs-target="#confirmDeleteModal-${user.id}" title="Xóa">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                                <div class="modal fade" id="confirmDeleteModal-${user.id}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog modal-dialog-centered">
                                                        <div class="modal-content text-start">
                                                            <div class="modal-header">
                                                                <h5 class="modal-title">Xác nhận xóa người dùng</h5>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                            </div>
                                                            <div class="modal-body">
                                                                Bạn có chắc chắn muốn xóa tài khoản <strong>${user.fullName}</strong> (${user.email}) không?
                                                            </div>
                                                            <div class="modal-footer">
                                                                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Hủy</button>
                                                                <a href="/admin/users/delete/${user.id}" class="btn btn-danger btn-sm">Xác nhận xóa</a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty users}">
                                        <tr>
                                            <td colspan="8" class="text-center text-muted py-5">
                                                <i class="fas fa-users-slash fa-2x mb-2 opacity-50"></i>
                                                <p class="mb-0">Không tìm thấy người dùng nào phù hợp.</p>
                                            </td>
                                        </tr>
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
