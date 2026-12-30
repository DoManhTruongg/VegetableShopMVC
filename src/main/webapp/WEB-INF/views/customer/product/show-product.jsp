<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>Sản Phẩm - Vegetable Shop</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
    <style>
        .vs-pagination-bar {
            display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between;
            gap: 0.75rem; padding: 1rem 0; margin-top: 2rem; border-top: 1px solid #e5e7eb;
        }
        .vs-pagination .page-link { color: #198754; border-radius: 8px !important; margin: 0 2px; }
        .vs-pagination .page-item.active .page-link { background-color: #00b207; border-color: #00b207; color: #fff; }
    </style>
</head>
<body>
    <div class="row m-0">
        <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
        <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

        <div id="cartMessage"
             style="display: none; position: fixed; width: 350px; top: 80px; right: 20px; background-color: #4CAF50; color: white; padding: 10px 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.2); z-index: 9999; font-weight: 600;">
        </div>

        <!-- Breadcrumb -->
        <div aria-label="breadcrumb" class="container mt-4" style="width: 75%;">
            <ol class="breadcrumb custom-breadcrumb align-items-center">
                <li><a href="/home" class="me-1"><i class="fa-solid fa-house-chimney"></i></a> <span class="mx-2 text-secondary">&gt;</span></li>
                <li><a href="/products" class="text-decoration-none">Sản Phẩm</a></li>
                <c:if test="${not empty keyword}">
                    <li><span class="mx-2 text-secondary">&gt;</span> <span class="text-success fw-semibold">Tìm kiếm: "${keyword}"</span></li>
                </c:if>
            </ol>
        </div>

        <!-- Filter Section -->
        <section id="product-filter" class="container mt-3" style="width: 75%;">
            <form method="get" action="${pageContext.request.contextPath}/products" class="bg-light p-3 rounded-3 border">
                <div class="row g-2 align-items-end">
                    <div class="col-md-3">
                        <label class="form-label small fw-semibold text-muted mb-1">Từ khóa</label>
                        <input type="text" name="keyword" value="${keyword}" class="form-control" placeholder="Tên rau củ, danh mục..." />
                    </div>
                    <div class="col-md-2">
                        <label class="form-label small fw-semibold text-muted mb-1">Danh mục</label>
                        <select name="category" class="form-select">
                            <option value="">Tất cả danh mục</option>
                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.id}" ${appliedFilters.category != null && appliedFilters.category == cat.id ? 'selected' : ''}>
                                    ${cat.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label small fw-semibold text-muted mb-1">Khoảng giá</label>
                        <select name="priceRange" class="form-select">
                            <option value="">Tất cả giá</option>
                            <option value="under50" ${appliedFilters.priceRange == 'under50' ? 'selected' : ''}>Dưới 50.000₫</option>
                            <option value="50to150" ${appliedFilters.priceRange == '50to150' ? 'selected' : ''}>50.000₫ – 150.000₫</option>
                            <option value="under300" ${appliedFilters.priceRange == 'under300' ? 'selected' : ''}>Dưới 300.000₫</option>
                            <option value="300to500" ${appliedFilters.priceRange == '300to500' ? 'selected' : ''}>300.000₫ – 500.000₫</option>
                            <option value="above500" ${appliedFilters.priceRange == 'above500' ? 'selected' : ''}>Trên 500.000₫</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label small fw-semibold text-muted mb-1">Sắp xếp</label>
                        <select name="sort" class="form-select">
                            <option value="newest" ${appliedFilters.sort == 'newest' ? 'selected' : ''}>Mới nhất</option>
                            <option value="priceAsc" ${appliedFilters.sort == 'priceAsc' ? 'selected' : ''}>Giá: Thấp đến cao</option>
                            <option value="priceDesc" ${appliedFilters.sort == 'priceDesc' ? 'selected' : ''}>Giá: Cao đến thấp</option>
                            <option value="nameAsc" ${appliedFilters.sort == 'nameAsc' ? 'selected' : ''}>Tên: A – Z</option>
                        </select>
                    </div>
                    <input type="hidden" name="limit" value="${pageSize}" />
                    <div class="col-md-3 d-flex gap-2">
                        <button type="submit" class="btn btn-success flex-grow-1"><i class="fa-solid fa-filter me-1"></i> Áp dụng</button>
                        <a href="/products" class="btn btn-outline-secondary" title="Xóa bộ lọc"><i class="fa-solid fa-rotate-left"></i></a>
                    </div>
                </div>
            </form>
        </section>

        <!-- Product Grid -->
        <section id="product-list" class="container mt-4 mb-5" style="width: 75%;">
            <c:if test="${not empty keyword}">
                <p class="text-muted mb-3">
                    Tìm thấy <strong class="text-success">${totalItems}</strong> sản phẩm cho từ khóa
                    <strong>"<c:out value="${keyword}" />"</strong>
                </p>
            </c:if>

            <c:choose>
                <c:when test="${not empty products}">
                    <div class="row g-4">
                        <c:forEach var="product" items="${products}">
                            <div class="col-lg-3 col-md-4 col-sm-6">
                                <div class="card product-card border-0 shadow-sm h-100 position-relative d-flex flex-column">
                                    <a href="${env}/products/detail/${product.id}">
                                        <img src="${env}/resources/images/product/${product.avatar}" alt="${product.name}"
                                             class="card-img-top" style="height:200px;object-fit:cover;"
                                             onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                    </a>
                                    <div class="product-info">
                                        <div class="product-left">
                                            <a href="${env}/products/detail/${product.id}" class="text-decoration-none name-product-goc">
                                                ${product.name}
                                            </a>
                                            <div class="price-rating">
                                                <span class="price-product">
                                                    <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="0" /> ₫
                                                </span>
                                                <span class="rating-product">★★★★★</span>
                                            </div>
                                        </div>
                                        <form class="addToCartForm" action="${env}/products/add-product-to-cart/${product.id}" method="post">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                            <button class="add-to-cart" type="submit" title="Thêm vào giỏ">
                                                <i class="fas fa-shopping-cart"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center py-5 bg-light rounded-3 border">
                        <i class="fa-solid fa-magnifying-glass fa-3x text-muted mb-3 opacity-50"></i>
                        <h5 class="fw-bold">Không tìm thấy sản phẩm nào</h5>
                        <p class="text-muted mb-3">Thử thay đổi từ khóa tìm kiếm hoặc xóa bớt bộ lọc để xem thêm sản phẩm.</p>
                        <a href="/products" class="btn btn-success rounded-pill px-4">Xem tất cả sản phẩm</a>
                    </div>
                </c:otherwise>
            </c:choose>

            <!-- Reusable DB-backed Pagination -->
            <c:set var="paramSizeName" value="limit" scope="request" />
            <jsp:include page="/WEB-INF/views/common/pagination.jsp" />
        </section>

        <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    </div>
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
</body>
</html>
