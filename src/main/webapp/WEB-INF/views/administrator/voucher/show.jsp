<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quản Lý Voucher - Vegetable Shop Admin</title>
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
                            <h1 class="vs-page-title">Quản Lý Voucher / Mã Giảm Giá</h1>
                            <p class="vs-page-subtitle">Tạo, chỉnh sửa, bật/tắt và theo dõi lượt sử dụng mã giảm giá</p>
                        </div>
                        <a href="/admin/vouchers/create" class="btn btn-vs-primary rounded-pill px-4">
                            <i class="fas fa-plus me-1"></i> Tạo voucher mới
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">${successMessage}<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger vs-alert alert-dismissible fade show">${errorMessage}<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>
                    </c:if>

                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/vouchers" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Tìm theo mã / tên</label>
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm" placeholder="VD: SALE10, FREESHIP..." />
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold text-muted mb-1">Trạng thái bật/tắt</label>
                                <select name="status" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="true" ${status == true ? 'selected' : ''}>Đang bật</option>
                                    <option value="false" ${status == false ? 'selected' : ''}>Đang tắt</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold text-muted mb-1">Thời gian hiệu lực</label>
                                <select name="validity" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="active" ${validity == 'active' ? 'selected' : ''}>Đang hiệu lực</option>
                                    <option value="upcoming" ${validity == 'upcoming' ? 'selected' : ''}>Sắp diễn ra</option>
                                    <option value="expired" ${validity == 'expired' ? 'selected' : ''}>Đã hết hạn</option>
                                    <option value="exhausted" ${validity == 'exhausted' ? 'selected' : ''}>Đã hết lượt</option>
                                </select>
                            </div>
                            <div class="col-md-2 d-flex gap-2">
                                <button type="submit" class="btn btn-vs-primary btn-sm flex-grow-1"><i class="fas fa-filter me-1"></i> Lọc</button>
                                <a href="/admin/vouchers" class="btn btn-outline-secondary btn-sm"><i class="fas fa-rotate-left"></i></a>
                            </div>
                        </form>
                    </div>

                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>Mã</th>
                                        <th>Tên chương trình</th>
                                        <th>Mức giảm</th>
                                        <th>Đơn tối thiểu</th>
                                        <th class="text-center">Lượt dùng</th>
                                        <th>Thời gian hiệu lực</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="v" items="${vouchers}">
                                        <tr>
                                            <td><span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-2 py-1 fw-bold">${v.code}</span></td>
                                            <td>
                                                <div class="fw-semibold">${v.name}</div>
                                                <div class="small text-muted text-truncate" style="max-width:200px;">${v.description}</div>
                                            </td>
                                            <td class="fw-semibold text-danger">
                                                <c:choose>
                                                    <c:when test="${v.discountType == 'PERCENT'}">
                                                        Giảm <fmt:formatNumber value="${v.discountValue}" maxFractionDigits="0" />%
                                                        <c:if test="${v.maxDiscountAmount != null && v.maxDiscountAmount > 0}">
                                                            <div class="small text-muted fw-normal">Tối đa <fmt:formatNumber value="${v.maxDiscountAmount}" pattern="#,##0" /> ₫</div>
                                                        </c:if>
                                                    </c:when>
                                                    <c:otherwise>
                                                        -<fmt:formatNumber value="${v.discountValue}" pattern="#,##0" /> ₫
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="small">
                                                <fmt:formatNumber value="${v.minOrderValue}" pattern="#,##0" /> ₫
                                            </td>
                                            <td class="text-center">
                                                <span class="fw-semibold">${v.usedCount}</span> / ${v.usageLimit}
                                                <div class="small text-muted">Còn ${v.remainingUsage}</div>
                                            </td>
                                            <td class="small text-muted text-nowrap">
                                                <div><i class="far fa-play-circle text-success me-1"></i>${v.startDate.toString().replace('T', ' ')}</div>
                                                <div><i class="far fa-stop-circle text-danger me-1"></i>${v.endDate.toString().replace('T', ' ')}</div>
                                            </td>
                                            <td class="text-center">
                                                <a href="/admin/vouchers/toggle-status/${v.id}" class="text-decoration-none">
                                                    <c:choose>
                                                        <c:when test="${!v.status}">
                                                            <span class="vs-badge vs-badge-secondary">Đã tắt</span>
                                                        </c:when>
                                                        <c:when test="${v.expired}">
                                                            <span class="vs-badge vs-badge-danger">Hết hạn</span>
                                                        </c:when>
                                                        <c:when test="${v.upcoming}">
                                                            <span class="vs-badge vs-badge-info">Sắp tới</span>
                                                        </c:when>
                                                        <c:when test="${v.remainingUsage <= 0}">
                                                            <span class="vs-badge vs-badge-warning">Hết lượt</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="vs-badge vs-badge-success">Hoạt động</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </a>
                                            </td>
                                            <td class="text-end text-nowrap">
                                                <a href="/admin/vouchers/update/${v.id}" class="btn btn-outline-warning vs-action-btn me-1" title="Sửa"><i class="fas fa-pen"></i></a>
                                                <a href="/admin/vouchers/delete/${v.id}" class="btn btn-outline-danger vs-action-btn"
                                                   onclick="return confirm('Xác nhận xóa voucher ${v.code}?')" title="Xóa"><i class="fas fa-trash"></i></a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty vouchers}">
                                        <tr><td colspan="8" class="text-center text-muted py-5">Chưa có voucher nào phù hợp.</td></tr>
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
