<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Thêm Người Dùng - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">Thêm Người Dùng Mới</h1>
                        <a href="/admin/users" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            <i class="fas fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>
                    <div class="vs-card" style="max-width:860px;">
                        <div class="vs-card-body">
                            <form:form method="post" action="/admin/users/create" modelAttribute="newUser" enctype="multipart/form-data" data-vs-validate="true">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Họ và tên <span class="text-danger">*</span></label>
                                        <form:input type="text" class="form-control" path="fullName" required="true" />
                                        <form:errors path="fullName" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Email <span class="text-danger">*</span></label>
                                        <form:input type="email" class="form-control" path="email" required="true" />
                                        <form:errors path="email" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Mật khẩu <span class="text-danger">*</span></label>
                                        <form:input type="password" class="form-control" path="password" required="true" />
                                        <form:errors path="password" cssClass="text-danger small" />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">Số điện thoại <span class="text-danger">*</span></label>
                                        <form:input type="text" class="form-control" path="phone" required="true" />
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label fw-semibold">Địa chỉ <span class="text-danger">*</span></label>
                                        <form:input type="text" class="form-control" path="address" required="true" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Vai trò</label>
                                        <form:select class="form-select" path="role.id">
                                            <c:forEach var="r" items="${roles}">
                                                <form:option value="${r.id}">${r.name}</form:option>
                                            </c:forEach>
                                        </form:select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Trạng thái</label>
                                        <form:select class="form-select" path="status">
                                            <form:option value="true">Hoạt động</form:option>
                                            <form:option value="false">Đã khóa</form:option>
                                        </form:select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label fw-semibold">Ảnh đại diện</label>
                                        <input class="form-control" type="file" accept=".png,.jpg,.jpeg,.webp" name="truongFile" />
                                    </div>
                                </div>
                                <div class="d-flex gap-2 mt-4">
                                    <button type="submit" class="btn btn-vs-primary px-4"><i class="fas fa-save me-1"></i> Tạo tài khoản</button>
                                    <a href="/admin/users" class="btn btn-outline-secondary">Hủy</a>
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
