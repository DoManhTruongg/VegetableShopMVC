<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <head>
            <meta name="_csrf" content="${_csrf.token}" />
            <meta name="_csrf_header" content="${_csrf.headerName}" />
        </head>

        <body>
            <header class="bg-white border-bottom">
                <div class="vs-content-container vs-header">
                    <!-- Left: Logo + Mobile Hamburger -->
                    <div class="d-flex align-items-center gap-2 flex-shrink-0">
                        <button class="vs-hamburger" type="button" data-bs-toggle="collapse"
                            data-bs-target="#mainNavCollapse" aria-controls="mainNavCollapse" aria-expanded="false"
                            aria-label="Mở menu">
                            <span></span><span></span><span></span>
                        </button>
                        <a href="/home" class="d-inline-flex align-items-center">
                            <img src="${env}/customer/img/logoVegetable-Shop.png" alt="Vegetable Shop"
                                class="logo-vegetable">
                        </a>
                    </div>

                    <!-- Center: Search Form with Live Autocomplete -->
                    <form class="t-search position-relative" action="${env}/products" method="get" autocomplete="off">
                        <div class="position-relative w-100">
                            <i class="fa-solid fa-magnifying-glass text-secondary position-absolute"
                                style="left: 16px; top: 50%; transform: translateY(-50%); z-index: 5;"></i>
                            <input type="search" id="headerSearchInput" name="keyword"
                                value="<c:out value='${not empty keyword ? keyword : param.keyword}' />"
                                class="form-control rounded-pill vs-search-input"
                                placeholder="Tìm kiếm rau củ quả sạch..." aria-label="Tìm kiếm">
                            <button
                                class="btn rounded-pill position-absolute end-0 top-50 translate-middle-y vs-search-btn"
                                type="submit" style="z-index: 5;">
                                Tìm Kiếm
                            </button>
                            <div id="searchSuggestionsBox"
                                class="bg-white border rounded-3 shadow position-absolute w-100 mt-1 d-none"
                                style="top: 100%; left: 0; z-index: 3000; max-height: 360px; overflow-y: auto;">
                            </div>
                        </div>
                    </form>

                    <!-- Right: Account Actions -->
                    <div class="vs-header-actions">
                        <c:if test="${not empty pageContext.request.userPrincipal}">
                            <div class="dropdown">
                                <a href="#" id="dropdownMenuLink" data-bs-toggle="dropdown" aria-expanded="false"
                                    class="d-inline-flex align-items-center gap-2 text-decoration-none text-dark">
                                    <span
                                        class="rounded-circle bg-success bg-opacity-10 text-success d-inline-flex align-items-center justify-content-center"
                                        style="width:40px;height:40px;">
                                        <i class="fas fa-user"></i>
                                    </span>
                                    <span class="d-none d-xl-inline fw-semibold small text-truncate"
                                        style="max-width:130px;">
                                        <c:out value="${sessionScope.fullName}" />
                                    </span>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end p-2 shadow border-0"
                                    aria-labelledby="dropdownMenuLink" style="min-width: 240px; z-index: 2500;">
                                    <li class="d-flex align-items-center flex-column py-2 border-bottom mb-2">
                                        <img src="${env}/resources/images/avatar/${sessionScope.avatar}"
                                            onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'"
                                            style="width: 64px; height: 64px; border-radius: 50%; object-fit: cover;">
                                        <div class="text-center mt-2 fw-semibold small">
                                            <c:out value="${sessionScope.fullName}" />
                                        </div>
                                    </li>
                                    <li><a class="dropdown-item rounded py-2 small" href="/vouchers"><i
                                                class="fa-solid fa-ticket text-success me-2"></i>Kho Voucher của tôi</a>
                                    </li>
                                    <li><a class="dropdown-item rounded py-2 small" href="/order/history"><i
                                                class="fa-solid fa-clock-rotate-left text-primary me-2"></i>Lịch sử mua
                                            hàng</a></li>
                                    <c:if test="${pageContext.request.isUserInRole('ADMIN')}">
                                        <li><a class="dropdown-item rounded py-2 small" href="/admin"><i
                                                    class="fa-solid fa-gauge text-warning me-2"></i>Trang quản trị</a>
                                        </li>
                                    </c:if>
                                    <li>
                                        <hr class="dropdown-divider my-1">
                                    </li>
                                    <li>
                                        <form method="post" action="/auth/logout" class="m-0">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                            <button class="dropdown-item text-danger rounded py-2 small">
                                                <i class="fa-solid fa-right-from-bracket me-2"></i>Đăng xuất
                                            </button>
                                        </form>
                                    </li>
                                </ul>
                            </div>
                        </c:if>
                        <c:if test="${empty pageContext.request.userPrincipal}">
                            <a href="/auth/login"
                                class="btn btn-success rounded-pill px-3 py-2 fw-semibold small text-nowrap">
                                <i class="fa-solid fa-right-to-bracket me-1"></i>
                                <span class="d-none d-sm-inline">Đăng nhập</span>
                            </a>
                        </c:if>
                    </div>
                </div>
            </header>

            <script>
                (function () {
                    const input = document.getElementById('headerSearchInput');
                    const box = document.getElementById('searchSuggestionsBox');
                    if (!input || !box) return;
                    let timer = null;

                    function escapeHtml(str) {
                        return String(str || '').replace(/[&<>"']/g, function (m) {
                            return ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[m];
                        });
                    }

                    function hideBox() {
                        box.classList.add('d-none');
                        box.innerHTML = '';
                    }

                    input.addEventListener('input', function () {
                        const q = this.value.trim();
                        clearTimeout(timer);
                        if (q.length < 1) { hideBox(); return; }
                        timer = setTimeout(() => {
                            fetch('${env}/products/search-suggestions?q=' + encodeURIComponent(q))
                                .then(res => res.ok ? res.json() : [])
                                .then(items => {
                                    if (!items || items.length === 0) {
                                        box.innerHTML = '<div class="p-3 text-center text-muted small">Không tìm thấy sản phẩm phù hợp.</div>';
                                        box.classList.remove('d-none');
                                        return;
                                    }
                                    let html = '';
                                    items.forEach(p => {
                                        const price = Number(p.price || 0).toLocaleString('vi-VN') + ' ₫';
                                        html += '<a href="${env}/products/detail/' + encodeURIComponent(p.id) + '" class="d-flex align-items-center gap-3 p-2 px-3 text-decoration-none text-dark border-bottom suggestion-item">'
                                            + '<img src="${env}/resources/images/product/' + escapeHtml(p.avatar || '') + '" style="width:44px;height:44px;object-fit:cover;border-radius:6px;" onerror="this.style.display=\'none\'">'
                                            + '<div class="flex-grow-1 overflow-hidden">'
                                            + '<div class="fw-semibold text-truncate small">' + escapeHtml(p.name) + '</div>'
                                            + '<div class="small text-success fw-bold">' + price + '</div>'
                                            + '</div></a>';
                                    });
                                    html += '<a href="${env}/products?keyword=' + encodeURIComponent(q) + '" class="d-block text-center py-2 small text-success fw-semibold text-decoration-none">Xem tất cả kết quả cho "' + escapeHtml(q) + '"</a>';
                                    box.innerHTML = html;
                                    box.classList.remove('d-none');
                                })
                                .catch(hideBox);
                        }, 250);
                    });

                    document.addEventListener('click', function (e) {
                        if (!box.contains(e.target) && e.target !== input) hideBox();
                    });
                })();
            </script>
        </body>