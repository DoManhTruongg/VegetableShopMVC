<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>${voucher.id == null ? 'Tạo' : 'Cập nhật'} Voucher - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">${voucher.id == null ? 'Tạo Voucher Mới' : 'Chỉnh Sửa Voucher'}</h1>
                        <a href="/admin/vouchers" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            <i class="fas fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>

                    <div class="vs-card" style="max-width:860px;">
                        <div class="vs-card-body">
                            <form:form method="post" action="/admin/vouchers/save" modelAttribute="voucher" data-vs-validate="true" id="voucherForm">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <form:hidden path="id" />

                                <div class="row g-3">
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Mã voucher <span class="text-danger">*</span></label>
                                        <form:input path="code" cssClass="form-control text-uppercase" placeholder="VD: GIAM20K" required="true" />
                                        <form:errors path="code" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-8">
                                        <label class="form-label fw-semibold">Tên chương trình <span class="text-danger">*</span></label>
                                        <form:input path="name" cssClass="form-control" placeholder="VD: Giảm 20% mừng ngày khai trương" required="true" />
                                        <form:errors path="name" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label fw-semibold">Mô tả</label>
                                        <form:input path="description" cssClass="form-control" placeholder="Điều kiện hoặc mô tả ngắn..." />
                                    </div>

                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Loại giảm giá <span class="text-danger">*</span></label>
                                        <form:select path="discountType" id="discountType" cssClass="form-select" onchange="toggleMaxDiscount()">
                                            <form:option value="PERCENT">Theo phần trăm (%)</form:option>
                                            <form:option value="FIXED">Số tiền cố định (₫)</form:option>
                                        </form:select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Giá trị giảm <span class="text-danger">*</span></label>
                                        <form:input path="discountValue" type="number" step="0.01" min="0.01" cssClass="form-control" required="true" />
                                        <form:errors path="discountValue" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-4" id="maxDiscountGroup">
                                        <label class="form-label fw-semibold">Giảm tối đa (₫)</label>
                                        <form:input path="maxDiscountAmount" type="number" step="1000" min="0" cssClass="form-control" placeholder="Để trống nếu không giới hạn" />
                                        <form:errors path="maxDiscountAmount" cssClass="text-danger small" />
                                    </div>

                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Đơn hàng tối thiểu (₫)</label>
                                        <form:input path="minOrderValue" type="number" step="1000" min="0" cssClass="form-control" />
                                        <form:errors path="minOrderValue" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Tổng lượt sử dụng <span class="text-danger">*</span></label>
                                        <form:input path="usageLimit" type="number" min="1" cssClass="form-control" required="true" />
                                        <form:errors path="usageLimit" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Trạng thái</label>
                                        <form:select path="status" cssClass="form-select">
                                            <form:option value="true">Bật hoạt động</form:option>
                                            <form:option value="false">Tạm tắt</form:option>
                                        </form:select>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Thời gian bắt đầu <span class="text-danger">*</span></label>
                                        <form:input path="startDate" type="datetime-local" cssClass="form-control" required="true" />
                                        <form:errors path="startDate" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Thời gian kết thúc <span class="text-danger">*</span></label>
                                        <form:input path="endDate" type="datetime-local" cssClass="form-control" required="true" />
                                        <form:errors path="endDate" cssClass="text-danger small" />
                                    </div>
                                </div>

                                <div class="d-flex gap-2 mt-4">
                                    <button type="submit" class="btn btn-vs-primary px-4"><i class="fas fa-save me-1"></i> Lưu voucher</button>
                                    <a href="/admin/vouchers" class="btn btn-outline-secondary">Hủy bỏ</a>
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
    <script>
        function toggleMaxDiscount() {
            const type = document.getElementById('discountType').value;
            document.getElementById('maxDiscountGroup').style.display = (type === 'PERCENT') ? '' : 'none';
        }
        toggleMaxDiscount();

        // Cross-field validation: endDate > startDate and percent <= 100
        document.getElementById('voucherForm').addEventListener('submit', function(e) {
            const type = document.getElementById('discountType').value;
            const valInput = this.querySelector('[name="discountValue"]');
            const startInput = this.querySelector('[name="startDate"]');
            const endInput = this.querySelector('[name="endDate"]');
            let ok = true;

            if (type === 'PERCENT' && parseFloat(valInput.value) > 100) {
                if (window.VSValidation) VSValidation.setFieldState(valInput, 'Phần trăm giảm giá không được vượt quá 100%.');
                ok = false;
            }
            if (startInput.value && endInput.value && new Date(endInput.value) <= new Date(startInput.value)) {
                if (window.VSValidation) VSValidation.setFieldState(endInput, 'Thời gian kết thúc phải sau thời gian bắt đầu.');
                ok = false;
            }
            if (!ok) {
                e.preventDefault();
                if (window.VSValidation) VSValidation.focusFirstInvalid(this);
            }
        });
    </script>
</body>
</html>
