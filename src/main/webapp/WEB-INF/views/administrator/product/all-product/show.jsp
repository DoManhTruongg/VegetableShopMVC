<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>Quản Lý Sản Phẩm - Vegetable Shop Admin</title>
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
                            <h1 class="vs-page-title">Quản Lý Sản Phẩm</h1>
                            <p class="vs-page-subtitle">Tìm kiếm, lọc tồn kho, lượt bán và sắp xếp linh hoạt</p>
                        </div>
                        <a href="/admin/products/creates" class="btn btn-vs-primary rounded-pill px-4">
                            <i class="fas fa-plus me-1"></i> Thêm sản phẩm
                        </a>
                    </div>

                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success vs-alert alert-dismissible fade show">
                            <i class="fas fa-check-circle me-2"></i>${successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <!-- Quick Filter Chips -->
                    <div class="d-flex flex-wrap gap-2 mb-3">
                        <a href="/admin/products" class="vs-quick-chip ${empty stockFilter && empty soldFilter && empty status && empty categoryId && empty keyword ? 'active' : ''}">
                            <i class="fas fa-layer-group"></i> Tất cả
                        </a>
                        <a href="/admin/products?stockFilter=low_stock&sort=stock_asc" class="vs-quick-chip ${stockFilter == 'low_stock' ? 'active' : ''}">
                            <i class="fas fa-triangle-exclamation text-warning"></i> Sắp hết hàng (1–10)
                        </a>
                        <a href="/admin/products?stockFilter=out_of_stock" class="vs-quick-chip ${stockFilter == 'out_of_stock' ? 'active' : ''}">
                            <i class="fas fa-circle-xmark text-danger"></i> Hết hàng (0)
                        </a>
                        <a href="/admin/products?stockFilter=in_stock" class="vs-quick-chip ${stockFilter == 'in_stock' ? 'active' : ''}">
                            <i class="fas fa-circle-check text-success"></i> Còn hàng
                        </a>
                        <a href="/admin/products?soldFilter=best_seller&sort=sold_desc" class="vs-quick-chip ${soldFilter == 'best_seller' ? 'active' : ''}">
                            <i class="fas fa-fire text-danger"></i> Bán chạy (≥10)
                        </a>
                        <a href="/admin/products?soldFilter=no_sold" class="vs-quick-chip ${soldFilter == 'no_sold' ? 'active' : ''}">
                            <i class="fas fa-box-open text-secondary"></i> Chưa có lượt bán
                        </a>
                    </div>

                    <!-- Filter Bar -->
                    <div class="vs-filter-bar">
                        <form method="get" action="/admin/products" class="row g-2 align-items-end">
                            <input type="hidden" name="size" value="${pageSize}" />
                            <div class="col-lg-3 col-md-6">
                                <label class="form-label small fw-semibold text-muted mb-1">Tìm theo tên sản phẩm</label>
                                <input type="text" name="keyword" value="${keyword}" class="form-control form-control-sm"
                                       placeholder="Nhập tên sản phẩm..." />
                            </div>
                            <div class="col-lg-2 col-md-6">
                                <label class="form-label small fw-semibold text-muted mb-1">Danh mục</label>
                                <select name="categoryId" class="form-select form-select-sm">
                                    <option value="">Tất cả danh mục</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.id}" ${categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-lg-1 col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Trạng thái</label>
                                <select name="status" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="true" ${status == true ? 'selected' : ''}>Đang bán</option>
                                    <option value="false" ${status == false ? 'selected' : ''}>Ẩn</option>
                                </select>
                            </div>
                            <div class="col-lg-2 col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Tồn kho</label>
                                <select name="stockFilter" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="in_stock" ${stockFilter == 'in_stock' ? 'selected' : ''}>Còn hàng (&gt;0)</option>
                                    <option value="low_stock" ${stockFilter == 'low_stock' ? 'selected' : ''}>Sắp hết (1–10)</option>
                                    <option value="out_of_stock" ${stockFilter == 'out_of_stock' ? 'selected' : ''}>Hết hàng (0)</option>
                                </select>
                            </div>
                            <div class="col-lg-2 col-md-4">
                                <label class="form-label small fw-semibold text-muted mb-1">Lượt bán</label>
                                <select name="soldFilter" class="form-select form-select-sm">
                                    <option value="">Tất cả</option>
                                    <option value="best_seller" ${soldFilter == 'best_seller' ? 'selected' : ''}>Bán chạy (≥10)</option>
                                    <option value="has_sold" ${soldFilter == 'has_sold' ? 'selected' : ''}>Đã có lượt bán</option>
                                    <option value="no_sold" ${soldFilter == 'no_sold' ? 'selected' : ''}>Chưa bán được</option>
                                </select>
                            </div>
                            <div class="col-lg-2 col-md-12">
                                <label class="form-label small fw-semibold text-muted mb-1">Sắp xếp theo</label>
                                <select name="sort" class="form-select form-select-sm">
                                    <option value="id_desc" ${sort == 'id_desc' ? 'selected' : ''}>Mới nhất</option>
                                    <option value="stock_asc" ${sort == 'stock_asc' ? 'selected' : ''}>Tồn kho tăng dần ↑</option>
                                    <option value="stock_desc" ${sort == 'stock_desc' ? 'selected' : ''}>Tồn kho giảm dần ↓</option>
                                    <option value="sold_asc" ${sort == 'sold_asc' ? 'selected' : ''}>Bán ít nhất lên đầu ↑</option>
                                    <option value="sold_desc" ${sort == 'sold_desc' ? 'selected' : ''}>Bán nhiều nhất lên đầu ↓</option>
                                    <option value="price_asc" ${sort == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
                                    <option value="price_desc" ${sort == 'price_desc' ? 'selected' : ''}>Giá giảm dần</option>
                                </select>
                            </div>
                            <div class="col-12 d-flex justify-content-end gap-2 mt-2">
                                <a href="/admin/products" class="btn btn-outline-secondary btn-sm px-3">
                                    <i class="fas fa-rotate-left me-1"></i> Đặt lại
                                </a>
                                <button type="submit" class="btn btn-vs-primary btn-sm px-4">
                                    <i class="fas fa-magnifying-glass me-1"></i> Áp dụng bộ lọc
                                </button>
                            </div>
                        </form>
                    </div>

                    <!-- Products Table Card -->
                    <div class="vs-card">
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Sản phẩm</th>
                                        <th>Danh mục</th>
                                        <th class="text-end">Giá bán</th>
                                        <th class="text-center">Tồn kho</th>
                                        <th class="text-center">Đã bán</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="dto" items="${products}">
                                        <c:set var="product" value="${dto.product}" />
                                        <tr>
                                            <td class="fw-semibold text-muted">#${product.id}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <img src="${env}/resources/images/product/${product.avatar}" alt="${product.name}"
                                                         class="vs-thumb" onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                                    <div>
                                                        <div class="fw-semibold">${product.name}</div>
                                                        <div class="small text-muted text-truncate" style="max-width:240px;">${product.shortDesc}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${product.category != null}">
                                                        <span class="vs-badge vs-badge-secondary">${product.category.name}</span>
                                                    </c:when>
                                                    <c:otherwise><span class="text-muted small">Chưa phân loại</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end fw-semibold text-success">
                                                <fmt:formatNumber value="${product.price}" pattern="#,##0" /> ₫
                                            </td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${product.quantity == 0}">
                                                        <span class="vs-badge vs-badge-danger">Hết (0)</span>
                                                    </c:when>
                                                    <c:when test="${product.quantity <= 10}">
                                                        <span class="vs-badge vs-badge-warning">${product.quantity}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="fw-semibold">${product.quantity}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-center">
                                                <span class="vs-badge ${dto.soldQuantity > 0 ? 'vs-badge-info' : 'vs-badge-secondary'}">
                                                    ${dto.soldQuantity}
                                                </span>
                                            </td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${product.status}">
                                                        <span class="vs-badge vs-badge-success"><i class="fas fa-check"></i> Đang bán</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="vs-badge vs-badge-secondary"><i class="fas fa-eye-slash"></i> Ẩn</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end text-nowrap">
                                                <a class="btn btn-outline-success vs-action-btn" href="/admin/products/views/${product.id}" title="Xem">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a class="btn btn-outline-warning vs-action-btn mx-1" href="/admin/products/updates/${product.id}" title="Sửa">
                                                    <i class="fas fa-pen"></i>
                                                </a>
                                                <button type="button" class="btn btn-outline-danger vs-action-btn"
                                                        data-bs-toggle="modal" data-bs-target="#confirmDeleteModal-${product.id}" title="Xóa">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                                <div class="modal fade" id="confirmDeleteModal-${product.id}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog modal-dialog-centered">
                                                        <div class="modal-content text-start">
                                                            <div class="modal-header">
                                                                <h5 class="modal-title">Xác nhận xóa sản phẩm</h5>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                            </div>
                                                            <div class="modal-body">
                                                                Bạn có chắc chắn muốn xóa sản phẩm <strong>${product.name}</strong> không?
                                                            </div>
                                                            <div class="modal-footer">
                                                                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Hủy</button>
                                                                <a href="/admin/products/deletes/${product.id}" class="btn btn-danger btn-sm">Xác nhận xóa</a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty products}">
                                        <tr>
                                            <td colspan="8" class="text-center text-muted py-5">
                                                <i class="fas fa-box-open fa-2x mb-2 opacity-50"></i>
                                                <p class="mb-0">Không tìm thấy sản phẩm nào phù hợp với bộ lọc.</p>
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
