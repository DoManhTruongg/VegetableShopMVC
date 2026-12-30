<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>${news.id == null ? 'Thêm' : 'Chỉnh sửa'} Bài Viết - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">${news.id == null ? 'Thêm Bài Viết Mới' : 'Chỉnh Sửa Bài Viết'}</h1>
                        <a href="/admin/news" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            <i class="fas fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>

                    <div class="vs-card">
                        <div class="vs-card-body">
                            <form:form method="post" action="/admin/news/save" modelAttribute="news" enctype="multipart/form-data" data-vs-validate="true">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <form:hidden path="id" />

                                <div class="row g-3">
                                    <div class="col-md-8">
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Tiêu đề bài viết <span class="text-danger">*</span></label>
                                            <form:input path="title" cssClass="form-control" placeholder="Nhập tiêu đề hấp dẫn..." required="true" />
                                            <form:errors path="title" cssClass="text-danger small" />
                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Mô tả ngắn</label>
                                            <form:textarea path="summary" cssClass="form-control" rows="2" placeholder="Tóm tắt ngắn hiển thị ở trang danh sách..." />
                                            <form:errors path="summary" cssClass="text-danger small" />
                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Nội dung chi tiết <span class="text-danger">*</span></label>
                                            <div class="small text-muted mb-1">Hỗ trợ HTML cơ bản (p, h2, h3, ul, li, strong, img...) hoặc văn bản thường.</div>
                                            <form:textarea path="content" cssClass="form-control" rows="12" placeholder="Nhập nội dung bài viết..." required="true" />
                                            <form:errors path="content" cssClass="text-danger small" />
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Ảnh đại diện</label>
                                            <input type="file" name="thumbnailFile" class="form-control" accept="image/*" />
                                            <c:if test="${not empty news.thumbnail}">
                                                <div class="mt-2">
                                                    <img src="${env}/resources/images/news/${news.thumbnail}" alt="Preview"
                                                         class="img-fluid rounded border" style="max-height:180px;object-fit:cover;width:100%;" />
                                                </div>
                                            </c:if>
                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Tác giả</label>
                                            <form:input path="author" cssClass="form-control" placeholder="Admin" />
                                        </div>

                                        <div class="mb-3">
                                            <label class="form-label fw-semibold">Ngày đăng</label>
                                            <form:input path="publishedAt" type="datetime-local" cssClass="form-control" />
                                        </div>

                                        <div class="mb-4">
                                            <label class="form-label fw-semibold">Trạng thái</label>
                                            <form:select path="status" cssClass="form-select">
                                                <form:option value="true">Hiển thị công khai</form:option>
                                                <form:option value="false">Ẩn bài viết</form:option>
                                            </form:select>
                                        </div>

                                        <div class="d-grid gap-2">
                                            <button type="submit" class="btn btn-vs-primary"><i class="fas fa-save me-1"></i> Lưu bài viết</button>
                                            <a href="/admin/news" class="btn btn-outline-secondary">Hủy bỏ</a>
                                        </div>
                                    </div>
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
