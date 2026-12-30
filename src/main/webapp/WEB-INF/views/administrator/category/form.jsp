<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>${category.id == null ? 'Thêm' : 'Sửa'} Danh Mục - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">${category.id == null ? 'Thêm Danh Mục Mới' : 'Cập Nhật Danh Mục'}</h1>
                        <a href="/admin/categories" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            <i class="fas fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger vs-alert">${errorMessage}</div>
                    </c:if>
                    <div class="vs-card" style="max-width:720px;">
                        <div class="vs-card-body">
                            <form method="post" action="/admin/categories/save" data-vs-validate="true">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <input type="hidden" name="id" value="${category.id}" />
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Tên danh mục <span class="text-danger">*</span></label>
                                    <input type="text" name="name" value="${category.name}" class="form-control" required placeholder="VD: Rau lá xanh" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Danh mục cha (tùy chọn)</label>
                                    <select name="parentId" class="form-select">
                                        <option value="">-- Không có --</option>
                                        <c:forEach var="c" items="${allCategories}">
                                            <c:if test="${category.id == null || c.id != category.id}">
                                                <option value="${c.id}" ${category.parent != null && category.parent.id == c.id ? 'selected' : ''}>${c.name}</option>
                                            </c:if>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="mb-4">
                                    <label class="form-label fw-semibold">Mô tả</label>
                                    <textarea name="description" class="form-control" rows="3" placeholder="Mô tả ngắn về danh mục...">${category.description}</textarea>
                                </div>
                                <div class="d-flex gap-2">
                                    <button type="submit" class="btn btn-vs-primary px-4"><i class="fas fa-save me-1"></i> Lưu danh mục</button>
                                    <a href="/admin/categories" class="btn btn-outline-secondary">Hủy</a>
                                </div>
                            </form>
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
