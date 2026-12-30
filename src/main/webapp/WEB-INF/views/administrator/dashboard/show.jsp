<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>Dashboard Thống Kê - Vegetable Shop Admin</title>
    <jsp:include page="/WEB-INF/views/administrator/layout/css.jsp" />
</head>
<body class="sb-nav-fixed">
    <jsp:include page="/WEB-INF/views/administrator/layout/header.jsp" />

    <div id="layoutSidenav">
        <jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp" />

        <div id="layoutSidenav_content">
            <main>
                <div class="container-fluid px-3 px-md-4">
                    <!-- Page Header -->
                    <div class="vs-page-header">
                        <div>
                            <h1 class="vs-page-title">Dashboard Thống Kê</h1>
                            <p class="vs-page-subtitle">Dữ liệu thực tế từ hệ thống (${fromDate} đến ${toDate})</p>
                        </div>
                        <div class="d-flex gap-2">
                            <a href="/admin/products/creates" class="btn btn-vs-primary btn-sm rounded-pill px-3">
                                <i class="fas fa-plus me-1"></i> Thêm sản phẩm
                            </a>
                            <a href="/admin/vouchers/create" class="btn btn-outline-success btn-sm rounded-pill px-3">
                                <i class="fas fa-ticket-alt me-1"></i> Tạo voucher
                            </a>
                        </div>
                    </div>

                    <!-- Filter Bar -->
                    <div class="vs-filter-bar">
                        <form method="get" action="/admin" id="dashboardFilterForm" class="row g-2 align-items-end">
                            <div class="col-md-2 col-sm-6">
                                <label class="form-label small fw-semibold text-muted mb-1">Loại thống kê</label>
                                <select name="filterType" id="filterTypeSelect" class="form-select form-select-sm" onchange="toggleDashboardFilters()">
                                    <option value="today" ${filterType == 'today' ? 'selected' : ''}>Hôm nay</option>
                                    <option value="day" ${filterType == 'day' ? 'selected' : ''}>Theo ngày</option>
                                    <option value="month" ${filterType == 'month' ? 'selected' : ''}>Theo tháng</option>
                                    <option value="year" ${filterType == 'year' ? 'selected' : ''}>Theo năm</option>
                                    <option value="custom" ${filterType == 'custom' ? 'selected' : ''}>Khoảng thời gian</option>
                                    <option value="all" ${filterType == 'all' ? 'selected' : ''}>Toàn thời gian</option>
                                </select>
                            </div>

                            <div class="col-md-2 col-sm-6" id="monthGroup">
                                <label class="form-label small fw-semibold text-muted mb-1">Tháng</label>
                                <select name="month" class="form-select form-select-sm">
                                    <c:forEach begin="1" end="12" var="m">
                                        <option value="${m}" ${selectedMonth == m ? 'selected' : ''}>Tháng ${m}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-2 col-sm-6" id="yearGroup">
                                <label class="form-label small fw-semibold text-muted mb-1">Năm</label>
                                <select name="year" class="form-select form-select-sm">
                                    <c:forEach begin="${currentYear - 4}" end="${currentYear}" var="y">
                                        <option value="${y}" ${selectedYear == y ? 'selected' : ''}>Năm ${y}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-2 col-sm-6" id="fromDateGroup">
                                <label class="form-label small fw-semibold text-muted mb-1">Từ ngày</label>
                                <input type="date" name="fromDate" value="${fromDate}" class="form-control form-control-sm" />
                            </div>

                            <div class="col-md-2 col-sm-6" id="toDateGroup">
                                <label class="form-label small fw-semibold text-muted mb-1">Đến ngày</label>
                                <input type="date" name="toDate" value="${toDate}" class="form-control form-control-sm" />
                            </div>

                            <div class="col-md-2 col-sm-12 d-flex gap-2">
                                <button type="submit" class="btn btn-vs-primary btn-sm flex-grow-1">
                                    <i class="fas fa-filter me-1"></i> Lọc dữ liệu
                                </button>
                                <a href="/admin" class="btn btn-outline-secondary btn-sm" title="Đặt lại">
                                    <i class="fas fa-rotate-left"></i>
                                </a>
                            </div>
                        </form>
                    </div>

                    <!-- Primary KPI Row -->
                    <div class="row g-3 mb-3">
                        <div class="col-xl-3 col-md-6">
                            <div class="vs-stat-card">
                                <div>
                                    <div class="vs-stat-label">Doanh thu (lọc)</div>
                                    <div class="vs-stat-value text-success">
                                        <fmt:formatNumber value="${totalRevenue}" type="number" maxFractionDigits="0" /> ₫
                                    </div>
                                    <div class="vs-stat-meta">Không tính đơn đã hủy</div>
                                </div>
                                <div class="vs-stat-icon vs-icon-green"><i class="fas fa-coins"></i></div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-md-6">
                            <div class="vs-stat-card">
                                <div>
                                    <div class="vs-stat-label">Đơn hàng (lọc / tổng)</div>
                                    <div class="vs-stat-value">${filteredOrders} <span class="fs-6 text-muted fw-normal">/ ${countOrders}</span></div>
                                    <div class="vs-stat-meta">
                                        <span class="text-success fw-semibold">${completedOrders}</span> xong ·
                                        <span class="text-warning fw-semibold">${processingOrders}</span> xử lý ·
                                        <span class="text-danger fw-semibold">${cancelledOrders}</span> hủy
                                    </div>
                                </div>
                                <div class="vs-stat-icon vs-icon-blue"><i class="fas fa-shopping-bag"></i></div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-md-6">
                            <div class="vs-stat-card">
                                <div>
                                    <div class="vs-stat-label">Sản phẩm &amp; Tồn kho</div>
                                    <div class="vs-stat-value">${countProducts} <span class="fs-6 text-muted fw-normal">SP</span></div>
                                    <div class="vs-stat-meta">
                                        Còn hàng: <strong>${countInStockProducts}</strong> · Tổng tồn: <strong>${totalStockQuantity}</strong>
                                    </div>
                                </div>
                                <div class="vs-stat-icon vs-icon-amber"><i class="fas fa-boxes-stacked"></i></div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-md-6">
                            <div class="vs-stat-card">
                                <div>
                                    <div class="vs-stat-label">Người dùng</div>
                                    <div class="vs-stat-value">${countUsers}</div>
                                    <div class="vs-stat-meta">Đăng ký mới trong kỳ: <strong class="text-primary">+${newUsersCount}</strong></div>
                                </div>
                                <div class="vs-stat-icon vs-icon-purple"><i class="fas fa-users"></i></div>
                            </div>
                        </div>
                    </div>

                    <!-- Secondary KPI Row -->
                    <div class="row g-3 mb-4">
                        <div class="col-xl-3 col-md-6">
                            <a href="/admin/orders?status=PENDING" class="text-decoration-none">
                                <div class="vs-stat-card py-3">
                                    <div>
                                        <div class="vs-stat-label">Đang xử lý</div>
                                        <div class="vs-stat-value fs-4 text-warning">${processingOrders}</div>
                                    </div>
                                    <div class="vs-stat-icon vs-icon-amber" style="width:40px;height:40px;font-size:1rem;">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <div class="col-xl-3 col-md-6">
                            <a href="/admin/products?stockFilter=low_stock" class="text-decoration-none">
                                <div class="vs-stat-card py-3">
                                    <div>
                                        <div class="vs-stat-label">Sắp hết hàng (≤10)</div>
                                        <div class="vs-stat-value fs-4 text-danger">${countLowStockProducts}</div>
                                    </div>
                                    <div class="vs-stat-icon vs-icon-red" style="width:40px;height:40px;font-size:1rem;">
                                        <i class="fas fa-triangle-exclamation"></i>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <div class="col-xl-3 col-md-6">
                            <a href="/admin/vouchers?validity=active" class="text-decoration-none">
                                <div class="vs-stat-card py-3">
                                    <div>
                                        <div class="vs-stat-label">Voucher đang chạy</div>
                                        <div class="vs-stat-value fs-4 text-teal">${countActiveVouchers}</div>
                                    </div>
                                    <div class="vs-stat-icon vs-icon-teal" style="width:40px;height:40px;font-size:1rem;">
                                        <i class="fas fa-ticket-alt"></i>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <div class="col-xl-3 col-md-6">
                            <a href="/admin/news" class="text-decoration-none">
                                <div class="vs-stat-card py-3">
                                    <div>
                                        <div class="vs-stat-label">Bài viết tin tức</div>
                                        <div class="vs-stat-value fs-4 text-primary">${countNews}</div>
                                    </div>
                                    <div class="vs-stat-icon vs-icon-blue" style="width:40px;height:40px;font-size:1rem;">
                                        <i class="fas fa-newspaper"></i>
                                    </div>
                                </div>
                            </a>
                        </div>
                    </div>

                    <!-- Charts Row 1 -->
                    <div class="row g-3 mb-3">
                        <div class="col-xl-8">
                            <div class="vs-card h-100">
                                <div class="vs-card-header">
                                    <span><i class="fas fa-chart-line text-success me-2"></i>Biểu đồ doanh thu theo thời gian</span>
                                    <span class="vs-badge vs-badge-success">
                                        <c:choose>
                                            <c:when test="${groupMode == 'year'}">Theo năm</c:when>
                                            <c:when test="${groupMode == 'month'}">Theo tháng</c:when>
                                            <c:otherwise>Theo ngày</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <div class="vs-card-body">
                                    <canvas id="revenueChart" height="105"></canvas>
                                    <div id="revenueEmpty" class="text-center text-muted py-4 d-none">
                                        <i class="fas fa-chart-area fa-2x mb-2 opacity-50"></i>
                                        <p class="mb-0 small">Chưa có dữ liệu doanh thu trong khoảng thời gian này.</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-4">
                            <div class="vs-card h-100">
                                <div class="vs-card-header">
                                    <span><i class="fas fa-chart-pie text-primary me-2"></i>Trạng thái đơn hàng</span>
                                </div>
                                <div class="vs-card-body d-flex flex-column justify-content-center">
                                    <canvas id="orderStatusChart" height="190"></canvas>
                                    <div class="row text-center mt-3 g-1 small">
                                        <div class="col-4">
                                            <span class="d-block fw-bold text-success fs-6">${completedOrders}</span>
                                            <span class="text-muted">Thành công</span>
                                        </div>
                                        <div class="col-4">
                                            <span class="d-block fw-bold text-warning fs-6">${processingOrders}</span>
                                            <span class="text-muted">Đang xử lý</span>
                                        </div>
                                        <div class="col-4">
                                            <span class="d-block fw-bold text-danger fs-6">${cancelledOrders}</span>
                                            <span class="text-muted">Đã hủy</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Charts Row 2: New Users + Top Selling Products -->
                    <div class="row g-3 mb-3">
                        <div class="col-xl-5">
                            <div class="vs-card h-100">
                                <div class="vs-card-header">
                                    <span><i class="fas fa-user-plus text-purple me-2"></i>Người dùng đăng ký mới</span>
                                    <span class="vs-badge vs-badge-info">+${newUsersCount} tài khoản</span>
                                </div>
                                <div class="vs-card-body">
                                    <canvas id="newUsersChart" height="150"></canvas>
                                    <div id="newUsersEmpty" class="text-center text-muted py-4 d-none">
                                        <i class="fas fa-users fa-2x mb-2 opacity-50"></i>
                                        <p class="mb-0 small">Không có người dùng mới trong khoảng thời gian này.</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-7">
                            <div class="vs-card h-100">
                                <div class="vs-card-header">
                                    <span><i class="fas fa-fire text-danger me-2"></i>Top sản phẩm bán chạy</span>
                                    <a href="/admin/products?sort=sold_desc" class="small text-success text-decoration-none fw-semibold">
                                        Xem tất cả <i class="fas fa-arrow-right ms-1"></i>
                                    </a>
                                </div>
                                <div class="table-responsive">
                                    <table class="table vs-table">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th>Sản phẩm</th>
                                                <th class="text-end">Đã bán</th>
                                                <th class="text-end">Tồn kho</th>
                                                <th class="text-end">Doanh thu</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="tp" items="${topProducts}" varStatus="st">
                                                <tr>
                                                    <td class="fw-bold text-muted">${st.index + 1}</td>
                                                    <td>
                                                        <div class="d-flex align-items-center gap-2">
                                                            <img src="${env}/resources/images/product/${tp.avatar}" alt="${tp.name}"
                                                                 class="vs-thumb" style="width:36px;height:36px;"
                                                                 onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                                            <a href="/admin/products/views/${tp.id}" class="text-dark fw-semibold text-decoration-none">
                                                                ${tp.name}
                                                            </a>
                                                        </div>
                                                    </td>
                                                    <td class="text-end"><span class="vs-badge vs-badge-success">${tp.soldQty}</span></td>
                                                    <td class="text-end">
                                                        <c:choose>
                                                            <c:when test="${tp.stock == 0}">
                                                                <span class="vs-badge vs-badge-danger">Hết</span>
                                                            </c:when>
                                                            <c:when test="${tp.stock <= 10}">
                                                                <span class="vs-badge vs-badge-warning">${tp.stock}</span>
                                                            </c:when>
                                                            <c:otherwise>${tp.stock}</c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-end fw-semibold text-success">
                                                        <fmt:formatNumber value="${tp.revenue}" type="number" maxFractionDigits="0" /> ₫
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty topProducts}">
                                                <tr>
                                                    <td colspan="5" class="text-center text-muted py-4">
                                                        Chưa có sản phẩm nào bán ra trong kỳ đã chọn.
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Recent Orders -->
                    <div class="vs-card">
                        <div class="vs-card-header">
                            <span><i class="fas fa-receipt text-primary me-2"></i>Đơn hàng gần đây</span>
                            <a href="/admin/orders" class="small text-success text-decoration-none fw-semibold">
                                Quản lý đơn hàng <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                        </div>
                        <div class="table-responsive">
                            <table class="table vs-table">
                                <thead>
                                    <tr>
                                        <th>Mã ĐH</th>
                                        <th>Khách hàng</th>
                                        <th>Ngày đặt</th>
                                        <th class="text-end">Tổng tiền</th>
                                        <th>Voucher</th>
                                        <th>Trạng thái</th>
                                        <th class="text-end">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="ord" items="${recentOrders}">
                                        <tr>
                                            <td class="fw-bold">#${ord.id}</td>
                                            <td>
                                                <div class="fw-semibold">${ord.fullname}</div>
                                                <div class="small text-muted">${ord.phone}</div>
                                            </td>
                                            <td class="small text-muted">
                                                <fmt:formatDate value="${ord.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                            </td>
                                            <td class="text-end fw-semibold">
                                                <fmt:formatNumber value="${ord.total}" type="number" maxFractionDigits="0" /> ₫
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty ord.voucherCode}">
                                                        <span class="vs-badge vs-badge-info">${ord.voucherCode}</span>
                                                    </c:when>
                                                    <c:otherwise><span class="text-muted small">—</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${ord.status == 'COMPLETED' || ord.status == 'Hoàn thành' || ord.status == 'Đã giao' || ord.status == 'DELIVERED'}">
                                                        <span class="vs-badge vs-badge-success">${ord.status}</span>
                                                    </c:when>
                                                    <c:when test="${ord.status == 'Đã Huỷ' || ord.status == 'Đã hủy' || ord.status == 'CANCELLED'}">
                                                        <span class="vs-badge vs-badge-danger">${ord.status}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="vs-badge vs-badge-warning">${ord.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-end">
                                                <a href="/admin/orders/views/${ord.id}" class="btn btn-outline-success vs-action-btn" title="Xem chi tiết">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty recentOrders}">
                                        <tr>
                                            <td colspan="7" class="text-center text-muted py-4">Chưa có đơn hàng nào trong hệ thống.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
        </div>
    </div>

    <jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />

    <script>
        function toggleDashboardFilters() {
            const type = document.getElementById('filterTypeSelect').value;
            document.getElementById('monthGroup').style.display = (type === 'month') ? '' : 'none';
            document.getElementById('yearGroup').style.display = (type === 'month' || type === 'year') ? '' : 'none';
            document.getElementById('fromDateGroup').style.display = (type === 'day' || type === 'custom') ? '' : 'none';
            document.getElementById('toDateGroup').style.display = (type === 'custom') ? '' : 'none';
        }
        toggleDashboardFilters();

        // Data injected from real DB queries
        const revenueLabels = ${revenueLabelsJson};
        const revenueValues = ${revenueValuesJson};
        const newUserLabels = ${newUserLabelsJson};
        const newUserValues = ${newUserValuesJson};
        const completedOrders = ${completedOrders};
        const processingOrders = ${processingOrders};
        const cancelledOrders = ${cancelledOrders};

        // 1. Revenue Line/Area Chart (Chart.js v2.8.0)
        const revCanvas = document.getElementById('revenueChart');
        if (revenueLabels.length === 0) {
            revCanvas.classList.add('d-none');
            document.getElementById('revenueEmpty').classList.remove('d-none');
        } else {
            new Chart(revCanvas, {
                type: 'line',
                data: {
                    labels: revenueLabels,
                    datasets: [{
                        label: 'Doanh thu (₫)',
                        data: revenueValues,
                        backgroundColor: 'rgba(22, 163, 74, 0.14)',
                        borderColor: '#16a34a',
                        borderWidth: 2.5,
                        pointRadius: 3.5,
                        pointBackgroundColor: '#16a34a',
                        lineTension: 0.25
                    }]
                },
                options: {
                    responsive: true,
                    legend: { display: false },
                    tooltips: {
                        callbacks: {
                            label: function(item) {
                                return Number(item.yLabel).toLocaleString('vi-VN') + ' ₫';
                            }
                        }
                    },
                    scales: {
                        xAxes: [{ gridLines: { display: false } }],
                        yAxes: [{
                            ticks: {
                                beginAtZero: true,
                                callback: function(val) {
                                    return Number(val).toLocaleString('vi-VN');
                                }
                            }
                        }]
                    }
                }
            });
        }

        // 2. Order Status Doughnut Chart (Chart.js v2.8.0)
        const statusCanvas = document.getElementById('orderStatusChart');
        const hasStatusData = (completedOrders + processingOrders + cancelledOrders) > 0;
        new Chart(statusCanvas, {
            type: 'doughnut',
            data: {
                labels: ['Thành công', 'Đang xử lý', 'Đã hủy'],
                datasets: [{
                    data: hasStatusData ? [completedOrders, processingOrders, cancelledOrders] : [1, 0, 0],
                    backgroundColor: hasStatusData ? ['#16a34a', '#f59e0b', '#ef4444'] : ['#e2e8f0', '#e2e8f0', '#e2e8f0'],
                    borderWidth: 2,
                    borderColor: '#ffffff'
                }]
            },
            options: {
                responsive: true,
                cutoutPercentage: 68,
                legend: { display: false },
                tooltips: { enabled: hasStatusData }
            }
        });

        // 3. New Users Bar Chart (Chart.js v2.8.0)
        const userCanvas = document.getElementById('newUsersChart');
        if (newUserLabels.length === 0) {
            userCanvas.classList.add('d-none');
            document.getElementById('newUsersEmpty').classList.remove('d-none');
        } else {
            new Chart(userCanvas, {
                type: 'bar',
                data: {
                    labels: newUserLabels,
                    datasets: [{
                        label: 'Người dùng mới',
                        data: newUserValues,
                        backgroundColor: 'rgba(124, 58, 237, 0.78)',
                        borderColor: '#7c3aed',
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    legend: { display: false },
                    scales: {
                        xAxes: [{ gridLines: { display: false } }],
                        yAxes: [{
                            ticks: {
                                beginAtZero: true,
                                stepSize: 1,
                                callback: function(v) { if (Math.floor(v) === v) return v; }
                            }
                        }]
                    }
                }
            });
        }
    </script>
</body>
</html>
