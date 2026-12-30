<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Kho Voucher Của Tôi - Vegetable Shop</title>
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
    <style>
        .voucher-ticket {
            display: flex; border: 1px dashed #16a34a; border-radius: 12px;
            overflow: hidden; background: #fff; box-shadow: 0 2px 8px rgba(0,0,0,0.04); height: 100%;
        }
        .voucher-ticket.muted { border-color: #cbd5e1; opacity: 0.72; }
        .voucher-left {
            background: linear-gradient(135deg, #22c55e, #15803d); color: #fff;
            min-width: 120px; padding: 1rem; display: flex; flex-direction: column;
            align-items: center; justify-content: center; text-align: center;
        }
        .voucher-ticket.muted .voucher-left { background: #94a3b8; }
        .voucher-right { padding: 1rem; flex-grow: 1; display: flex; flex-direction: column; justify-content: space-between; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

    <section class="container py-5" style="width:75%;">
        <div class="d-flex flex-wrap align-items-center justify-content-between mb-4">
            <div>
                <h2 class="fw-bold mb-1"><i class="fa-solid fa-ticket text-success me-2"></i>Kho Voucher Của Tôi</h2>
                <p class="text-muted mb-0">Lưu mã giảm giá và sử dụng ngay khi thanh toán đơn hàng</p>
            </div>
            <a href="/products" class="btn btn-outline-success rounded-pill px-4">Tiếp tục mua sắm</a>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show">
                <i class="fa-solid fa-circle-check me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="fa-solid fa-circle-exclamation me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Tabs -->
        <ul class="nav nav-pills mb-4 gap-2" id="voucherTabs" role="tablist">
            <li class="nav-item">
                <button class="nav-link active rounded-pill px-4" data-bs-toggle="pill" data-bs-target="#tab-available">
                    Có thể nhận (${availableVouchers.size()})
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link rounded-pill px-4" data-bs-toggle="pill" data-bs-target="#tab-saved">
                    Đã lưu (${savedVouchers.size()})
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link rounded-pill px-4" data-bs-toggle="pill" data-bs-target="#tab-used">
                    Đã sử dụng (${usedVouchers.size()})
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link rounded-pill px-4" data-bs-toggle="pill" data-bs-target="#tab-expired">
                    Hết hạn (${expiredVouchers.size()})
                </button>
            </li>
        </ul>

        <div class="tab-content">
            <!-- Available to Claim -->
            <div class="tab-pane fade show active" id="tab-available">
                <div class="row g-3">
                    <c:forEach var="v" items="${availableVouchers}">
                        <div class="col-md-6">
                            <div class="voucher-ticket">
                                <div class="voucher-left">
                                    <div class="fw-bold fs-4">
                                        <c:choose>
                                            <c:when test="${v.discountType == 'PERCENT'}">-<fmt:formatNumber value="${v.discountValue}" maxFractionDigits="0" />%</c:when>
                                            <c:otherwise>-<fmt:formatNumber value="${v.discountValue / 1000}" maxFractionDigits="0" />K</c:otherwise>
                                        </c:choose>
                                    </div>
                                    <small class="opacity-75">Còn ${v.remainingUsage} lượt</small>
                                </div>
                                <div class="voucher-right">
                                    <div>
                                        <div class="d-flex justify-content-between align-items-start gap-2">
                                            <h6 class="fw-bold mb-1">${v.name}</h6>
                                            <span class="badge bg-success bg-opacity-10 text-success">${v.code}</span>
                                        </div>
                                        <div class="small text-muted mb-1">
                                            Đơn tối thiểu: <strong><fmt:formatNumber value="${v.minOrderValue}" pattern="#,##0" /> ₫</strong>
                                            <c:if test="${v.maxDiscountAmount != null && v.maxDiscountAmount > 0}">
                                                · Tối đa <fmt:formatNumber value="${v.maxDiscountAmount}" pattern="#,##0" /> ₫
                                            </c:if>
                                        </div>
                                        <div class="small text-muted"><i class="fa-regular fa-clock me-1"></i>HSD: ${v.endDate.toString().replace('T', ' ')}</div>
                                    </div>
                                    <div class="mt-2 text-end">
                                        <form method="post" action="/vouchers/save/${v.id}" class="d-inline">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                            <button type="submit" class="btn btn-success btn-sm rounded-pill px-3">
                                                <i class="fa-solid fa-bookmark me-1"></i> Lưu mã
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <c:if test="${empty availableVouchers}">
                        <div class="col-12"><div class="text-center text-muted py-5 bg-light rounded-3 border">Hiện không còn voucher mới để nhận.</div></div>
                    </c:if>
                </div>
            </div>

            <!-- Saved Active -->
            <div class="tab-pane fade" id="tab-saved">
                <div class="row g-3">
                    <c:forEach var="uv" items="${savedVouchers}">
                        <c:set var="v" value="${uv.voucher}" />
                        <div class="col-md-6">
                            <div class="voucher-ticket">
                                <div class="voucher-left">
                                    <div class="fw-bold fs-4">
                                        <c:choose>
                                            <c:when test="${v.discountType == 'PERCENT'}">-<fmt:formatNumber value="${v.discountValue}" maxFractionDigits="0" />%</c:when>
                                            <c:otherwise>-<fmt:formatNumber value="${v.discountValue / 1000}" maxFractionDigits="0" />K</c:otherwise>
                                        </c:choose>
                                    </div>
                                    <small class="opacity-75">Đã lưu</small>
                                </div>
                                <div class="voucher-right">
                                    <div>
                                        <h6 class="fw-bold mb-1">${v.name}</h6>
                                        <div class="small text-muted mb-1">Mã: <strong class="text-success">${v.code}</strong> · Đơn tối thiểu: <fmt:formatNumber value="${v.minOrderValue}" pattern="#,##0" /> ₫</div>
                                        <div class="small text-muted"><i class="fa-regular fa-clock me-1"></i>HSD: ${v.endDate.toString().replace('T', ' ')}</div>
                                    </div>
                                    <div class="mt-2 d-flex justify-content-end gap-2">
                                        <button type="button" class="btn btn-outline-success btn-sm rounded-pill px-3"
                                                onclick="navigator.clipboard.writeText('${v.code}'); alert('Đã sao chép mã: ${v.code}');">
                                            <i class="fa-regular fa-copy me-1"></i> Sao chép mã
                                        </button>
                                        <a href="/products/cart" class="btn btn-success btn-sm rounded-pill px-3">Dùng ngay</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <c:if test="${empty savedVouchers}">
                        <div class="col-12"><div class="text-center text-muted py-5 bg-light rounded-3 border">Bạn chưa lưu voucher nào khả dụng.</div></div>
                    </c:if>
                </div>
            </div>

            <!-- Used -->
            <div class="tab-pane fade" id="tab-used">
                <div class="row g-3">
                    <c:forEach var="uv" items="${usedVouchers}">
                        <c:set var="v" value="${uv.voucher}" />
                        <div class="col-md-6">
                            <div class="voucher-ticket muted">
                                <div class="voucher-left"><div class="fw-bold">${v.code}</div><small>Đã dùng</small></div>
                                <div class="voucher-right">
                                    <h6 class="fw-bold mb-1">${v.name}</h6>
                                    <div class="small text-muted">Đã sử dụng lúc: ${uv.usedAt != null ? uv.usedAt.toString().replace('T', ' ') : ''}</div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <c:if test="${empty usedVouchers}">
                        <div class="col-12"><div class="text-center text-muted py-5 bg-light rounded-3 border">Bạn chưa sử dụng voucher nào.</div></div>
                    </c:if>
                </div>
            </div>

            <!-- Expired -->
            <div class="tab-pane fade" id="tab-expired">
                <div class="row g-3">
                    <c:forEach var="uv" items="${expiredVouchers}">
                        <c:set var="v" value="${uv.voucher}" />
                        <div class="col-md-6">
                            <div class="voucher-ticket muted">
                                <div class="voucher-left"><div class="fw-bold">${v.code}</div><small>Hết hạn</small></div>
                                <div class="voucher-right">
                                    <h6 class="fw-bold mb-1">${v.name}</h6>
                                    <div class="small text-muted">Hết hạn: ${v.endDate.toString().replace('T', ' ')}</div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <c:if test="${empty expiredVouchers}">
                        <div class="col-12"><div class="text-center text-muted py-5 bg-light rounded-3 border">Không có voucher hết hạn.</div></div>
                    </c:if>
                </div>
            </div>
        </div>
    </section>

    <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
</body>
</html>
