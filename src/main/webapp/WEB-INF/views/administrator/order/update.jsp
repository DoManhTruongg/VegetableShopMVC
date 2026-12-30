<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cập Nhật Đơn Hàng #${newOrder.id} - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">Cập Nhật Đơn Hàng #${newOrder.id}</h1>
                        <a href="/admin/orders" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            <i class="fas fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>

                    <div class="vs-card" style="max-width:640px;">
                        <div class="vs-card-body">
                            <form:form method="post" action="/admin/orders/update" modelAttribute="newOrder">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <form:hidden path="id" />

                                <div class="mb-3 p-3 rounded bg-light border d-flex justify-content-between">
                                    <div>
                                        <div class="small text-muted">Mã đơn hàng</div>
                                        <div class="fw-bold">#${newOrder.id}</div>
                                    </div>
                                    <div class="text-end">
                                        <div class="small text-muted">Tổng thanh toán</div>
                                        <div class="fw-bold text-success"><fmt:formatNumber type="number" value="${newOrder.total}" maxFractionDigits="0" /> ₫</div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Khách hàng</label>
                                    <input type="text" class="form-control" value="${newOrder.fullname}" disabled />
                                </div>

                                <div class="mb-4">
                                    <label class="form-label fw-semibold">Trạng thái đơn hàng</label>
                                    <form:select class="form-select" path="status">
                                        <form:option value="PENDING">PENDING (Chờ xác nhận)</form:option>
                                        <form:option value="Đang xử lý">Đang xử lý</form:option>
                                        <form:option value="Đang giao">Đang giao</form:option>
                                        <form:option value="COMPLETED">COMPLETED (Hoàn thành)</form:option>
                                        <form:option value="Hoàn thành">Hoàn thành</form:option>
                                        <form:option value="Đã Huỷ">Đã Huỷ</form:option>
                                    </form:select>
                                </div>

                                <div class="d-flex gap-2">
                                    <button type="submit" class="btn btn-vs-primary px-4"><i class="fas fa-save me-1"></i> Cập nhật</button>
                                    <a href="/admin/orders" class="btn btn-outline-secondary">Hủy</a>
                                </div>
                            </form:form>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />
</body>
</html>
