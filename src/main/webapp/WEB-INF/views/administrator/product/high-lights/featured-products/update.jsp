<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
    content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<title>Update Featured Product - SB Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp"></jsp:include>
<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp"></jsp:include>
</head>
<body class="sb-nav-fixed">
    <jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>
    <div id="layoutSidenav">
        <jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp"></jsp:include>
        <div id="layoutSidenav_content">
            <main>
                <div class="container-fluid px-4">
                    <h1 class="mt-4">Update Featured Product</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item active">Featured Products</li>
                    </ol>

                    <div class="container mt-3">
                        <div class="col-md-8 col-12 mx-auto">
                            <form:form method="post"
                                action="/admin/products/highlights/featured/update"
                                modelAttribute="updateFeaturedProduct">

                                <!-- Hidden ID -->
                                <form:hidden path="id" />

                                <!-- Select Product -->
                                <div class="mb-3">
                                    <label class="form-label">Select Product:</label>
                                    <form:select path="product.id" id="productSelect"
                                        class="form-select" disabled="true">
                                        <c:forEach items="${products}" var="p">
                                            <option value="${p.id}"
                                                data-image="${env}/resources/images/product/${p.avatar}"
                                                data-name="${p.name}"
                                                data-price="${p.price}"
                                                ${p.id == updateFeaturedProduct.product.id ? 'selected' : ''}>
                                                ${p.name}
                                            </option>
                                        </c:forEach>
                                    </form:select>
                                    <!-- Khi disabled thì giá trị không gửi đi -->
                                    <input type="hidden" name="product.id"
                                        value="${updateFeaturedProduct.product.id}" />
                                </div>

                                <!-- Product Preview -->
                                <div class="mb-3" id="productPreview">
                                    <img id="productImage"
                                        src="${env}/resources/images/product/${updateFeaturedProduct.product.avatar}"
                                        alt="Product Image" style="max-width: 200px;">
                                    <p id="productName">
                                        Name: ${updateFeaturedProduct.product.name}
                                    </p>
                                    <p id="productPrice">
                                        Price:
                                        <fmt:formatNumber value="${updateFeaturedProduct.product.price}"
                                            pattern="#,##0" /> ₫
                                    </p>
                                </div>

                                <!-- Display Order -->
                                <div class="mb-3">
                                    <label class="form-label">Display Order:</label>
                                    <form:input type="number" class="form-control"
                                        path="displayOrder" />
                                </div>

                                <!-- Note -->
                                <div class="mb-3">
                                    <label class="form-label">Note:</label>
                                    <form:input type="text" class="form-control" path="note" />
                                </div>

                                <!-- Highlight Type -->
                                <div class="mb-3">
                                    <label class="form-label">Highlight Type:</label>
                                    <input type="text" class="form-control"
                                        value="FEATURED" readonly disabled="true" />
                                </div>

                                <!-- Submit -->
                                <div class="mb-3">
                                    <button type="submit" class="btn btn-primary">Save</button>
                                    <a href="/admin/products/highlights/featured"
                                        class="btn btn-secondary">Cancel</a>
                                </div>

                            </form:form>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
        </div>
    </div>

    <!-- JS preview -->
    <script>
        const select = document.getElementById('productSelect');
        const img = document.getElementById('productImage');
        const nameEl = document.getElementById('productName');
        const priceEl = document.getElementById('productPrice');

        function updatePreview() {
            const selected = select.options[select.selectedIndex];
            if (!selected) return;
            const image = selected.getAttribute('data-image');
            const name = selected.getAttribute('data-name');
            const price = selected.getAttribute('data-price');

            img.src = image || '';
            nameEl.textContent = name ? "Name: " + name : "";
            priceEl.textContent = price ? "Price: " +
                Number(price).toLocaleString('vi-VN', { style: 'currency', currency: 'VND' }) : "";
        }

        select.addEventListener('change', updatePreview);
    </script>
</body>
</html>
