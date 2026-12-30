<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Đơn Hàng - Vegetable Shop Admin</title>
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
                            <h1 class="vs-page-title">Quản Lý Đơn Hàng</h1>
                            <p class="vs-page-subtitle">Theo dõi trạng thái, tìm kiếm và xử lý đơn hàng khách đặt</p>
                        </div>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">
                            <i class="fas fa-check-circle me-2"></i>${successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/orders" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold text-muted mb-1">Tìm kiếm</label>
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm"
                                       placeholder="Mã ĐH, tên, SĐT, email..." />
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold text-muted mb-1">Trạng thái</label>
                                <select name="status" class="form-select form-select-sm">
                                    <option value="">Tất cả trạng thái</option>
                                    <option value="PENDING" ${status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                                    <option value="Đang xử lý" ${status == 'Đang xử lý' ? 'selected' : ''}>Đang xử lý</option>
                                    <option value="Đang giao" ${status == 'Đang giao' ? 'selected' : ''}>Đang giao</option>
                                    <option value="COMPLETED" ${status == 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                                    <option value="Hoàn thành" ${status == 'Hoàn thành' ? 'selected' : ''}>Hoàn thành</option>
                                    <option value="Đã Huỷ" ${status == 'Đã Huỷ' ? 'selected' : ''}>Đã Huỷ</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold text-muted mb-1">Từ ngày</label>
                                <input type="date" name="fromDate" value="${fromDate}" class="form-control form-control-sm" />
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold text-muted mb-1">Đến ngày</label>
                                <input type="date" name="toDate" value="${toDate}" class="form-control form-control-sm" />
                            </div>
                            <div class="col-md-3 d-flex gap-2">
                                <button type="submit" class="btn btn-vs-primary btn-sm flex-grow-1">
                                    <i class="fas fa-filter me-1"></i> Lọc đơn hàng
                                </button>
                                <a href="/admin/orders" class="btn btn-outline-secondary btn-sm">
                                    <i class="fas fa-rotate-left"></i>
                                </a>
                            </div>
                        </form>
                    </div>

                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>Mã ĐH</th>
                                        <th>Khách hàng</th>
                                        <th>Ngày đặt</th>
                                        <th class="text-end">Tạm tính</th>
                                        <th class="text-end">Giảm giá</th>
                                        <th class="text-end">Tổng tiền</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="order" items="${orders}">
                                        <tr>
                                            <td class="fw-bold">#${order.id}</td>
                                            <td>
                                                <div class="fw-semibold">${order.fullname}</div>
                                                <div class="small text-muted">${order.phone}</div>
                                            </td>
                                            <td class="small text-muted">
                                                <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                            </td>
                                            <td class="text-end text-muted small">
                                                <fmt:formatNumber value="${order.subtotal > 0 ? order.subtotal : order.total}" type="number" maxFractionDigits="0" /> ₫
                                            </td>
                                            <td class="text-end small">
                                                <c:choose>
                                                    <c:when test="${order.discountAmount > 0}">
                                                        <span class="text-danger fw-semibold">-<fmt:formatNumber value="${order.discountAmount}" type="number" maxFractionDigits="0" /> ₫</span>
                                                        <div class="small text-muted">${order.voucherCode}</div>
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end fw-semibold text-success">
                                                <fmt:formatNumber value="${order.total}" type="number" maxFractionDigits="0" /> ₫
                                            </td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${order.status == 'COMPLETED' || order.status == 'Hoàn thành' || order.status == 'Đã giao' || order.status == 'DELIVERED'}">
                                                        <span class="vs-badge vs-badge-success">${order.status}</span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'Đã Huỷ' || order.status == 'Đã hủy' || order.status == 'CANCELLED'}">
                                                        <span class="vs-badge vs-badge-danger">${order.status}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="vs-badge vs-badge-warning">${order.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end text-nowrap">
                                                <a href="/admin/orders/views/${order.id}" class="btn btn-outline-success vs-action-btn" title="Xem">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a href="/admin/orders/updates/${order.id}" class="btn btn-outline-warning vs-action-btn mx-1" title="Cập nhật">
                                                    <i class="fas fa-pen"></i>
                                                </a>
                                                <a href="/admin/orders/delete/${order.id}" class="btn btn-outline-danger vs-action-btn"
                                                   onclick="return confirm('Xác nhận xóa đơn hàng #${order.id}?')" title="Xóa">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty orders}">
                                        <tr>
                                            <td colspan="8" class="text-center text-muted py-5">Không tìm thấy đơn hàng nào.</td>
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
