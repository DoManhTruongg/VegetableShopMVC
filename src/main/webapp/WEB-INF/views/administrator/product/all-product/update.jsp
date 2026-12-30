<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Cập Nhật Sản Phẩm - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">Cập Nhật Sản Phẩm #${updateProduct.id}</h1>
                        <a href="/admin/products" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            <i class="fas fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>

                    <div class="vs-card">
                        <div class="vs-card-body">
                            <form:form method="post" action="/admin/products/update" modelAttribute="updateProduct" enctype="multipart/form-data" data-vs-validate="true">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <form:hidden path="id" />
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Tên sản phẩm <span class="text-danger">*</span></label>
                                            <form:input type="text" class="form-control" path="name" required="true" />
                                            <form:errors path="name" cssClass="text-danger small" />
                                        </div>
                                        <div class="row g-2 mb-3">
                                            <div class="col-6">
                                                <label class="form-label fw-semibold">Giá bán (₫) <span class="text-danger">*</span></label>
                                                <form:input type="number" step="100" class="form-control" path="price" required="true" />
                                                <form:errors path="price" cssClass="text-danger small" />
                                            </div>
                                            <div class="col-6">
                                                <label class="form-label fw-semibold">Giá vốn (₫)</label>
                                                <form:input type="number" step="100" class="form-control" path="costPrice" />
                                                <form:errors path="costPrice" cssClass="text-danger small" />
                                            </div>
                                        </div>
                                        <div class="row g-2 mb-3">
                                            <div class="col-6">
                                                <label class="form-label fw-semibold">Danh mục</label>
                                                <select name="categoryId" class="form-select">
                                                    <option value="">-- Chọn danh mục --</option>
                                                    <c:forEach var="cat" items="${categories}">
                                                        <option value="${cat.id}" ${updateProduct.category != null && updateProduct.category.id == cat.id ? 'selected' : ''}>${cat.name}</option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                            <div class="col-6">
                                                <label class="form-label fw-semibold">Số lượng tồn kho <span class="text-danger">*</span></label>
                                                <form:input type="number" min="0" class="form-control" path="quantity" required="true" />
                                                <form:errors path="quantity" cssClass="text-danger small" />
                                            </div>
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Đổi ảnh đại diện (tùy chọn)</label>
                                            <input class="form-control" type="file" id="avatarFile" accept=".png,.jpg,.jpeg,.webp" name="truongFile" />
                                            <c:if test="${not empty updateProduct.avatar}">
                                                <img src="${env}/resources/images/product/${updateProduct.avatar}" id="avatarPreview"
                                                     class="mt-2 rounded border" style="max-height:180px;" alt="Preview" />
                                            </c:if>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Mô tả ngắn <span class="text-danger">*</span></label>
                                            <form:textarea class="form-control" path="shortDesc" rows="3" required="true" />
                                            <form:errors path="shortDesc" cssClass="text-danger small" />
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Mô tả chi tiết <span class="text-danger">*</span></label>
                                            <form:textarea class="form-control" path="detailDesc" rows="5" required="true" />
                                            <form:errors path="detailDesc" cssClass="text-danger small" />
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Trạng thái</label>
                                            <form:select class="form-select" path="status">
                                                <form:option value="true">Đang bán (Hiển thị)</form:option>
                                                <form:option value="false">Ẩn sản phẩm</form:option>
                                            </form:select>
                                        </div>
                                    </div>
                                </div>

                                <div class="d-flex gap-2 mt-3">
                                    <button type="submit" class="btn btn-vs-primary px-4"><i class="fas fa-save me-1"></i> Lưu thay đổi</button>
                                    <a href="/admin/products" class="btn btn-outline-secondary">Hủy</a>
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
        document.getElementById('avatarFile').addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                const img = document.getElementById('avatarPreview');
                if (img) {
                    img.src = URL.createObjectURL(file);
                    img.style.display = 'block';
                }
            }
        });
    </script>
</body>
</html>
