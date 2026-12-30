<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Chi Tiết Sản Phẩm - Vegetable Shop Admin</title>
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
                        <h1 class="vs-page-title">Chi Tiết Sản Phẩm #${product.id}</h1>
                        <div class="d-flex gap-2">
                            <a href="/admin/products/updates/${product.id}" class="btn btn-warning btn-sm rounded-pill px-3"><i class="fas fa-pen me-1"></i> Sửa sản phẩm</a>
                            <a href="/admin/products" class="btn btn-outline-secondary btn-sm rounded-pill px-3"><i class="fas fa-arrow-left me-1"></i> Quay lại</a>
                        </div>
                    </div>

                    <div class="vs-card" style="max-width:920px;">
                        <div class="vs-card-body">
                            <div class="row g-4">
                                <div class="col-md-4">
                                    <img src="${env}/resources/images/product/${product.avatar}" alt="${product.name}"
                                         class="img-fluid rounded-3 border w-100" style="max-height:300px;object-fit:cover;"
                                         onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                </div>
                                <div class="col-md-8">
                                    <h3 class="fw-bold mb-2">${product.name}</h3>
                                    <div class="d-flex flex-wrap gap-2 mb-3">
                                        <span class="vs-badge vs-badge-secondary">${product.category != null ? product.category.name : 'Chưa phân loại'}</span>
                                        <c:choose>
                                            <c:when test="${product.status}"><span class="vs-badge vs-badge-success">Đang bán</span></c:when>
                                            <c:otherwise><span class="vs-badge vs-badge-secondary">Đang ẩn</span></c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="row g-2 mb-3">
                                        <div class="col-sm-4">
                                            <div class="p-2 rounded bg-light border">
                                                <div class="small text-muted">Giá bán</div>
                                                <div class="fw-bold text-success"><fmt:formatNumber value="${product.price}" pattern="#,##0" /> ₫</div>
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <div class="p-2 rounded bg-light border">
                                                <div class="small text-muted">Giá vốn</div>
                                                <div class="fw-bold"><fmt:formatNumber value="${product.costPrice}" pattern="#,##0" /> ₫</div>
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <div class="p-2 rounded bg-light border">
                                                <div class="small text-muted">Tồn kho</div>
                                                <div class="fw-bold ${product.quantity <= 10 ? 'text-danger' : ''}">${product.quantity}</div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="mb-2"><strong>Mô tả ngắn:</strong><p class="text-muted mb-2">${product.shortDesc}</p></div>
                                    <div><strong>Mô tả chi tiết:</strong><p class="text-muted mb-0">${product.detailDesc}</p></div>
                                </div>
                            </div>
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
