<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Tin Tức &amp; Cẩm Nang Sức Khỏe - Vegetable Shop</title>
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
    <style>
        .news-card { transition: transform .2s ease, box-shadow .2s ease; border-radius: 12px; overflow: hidden; }
        .news-card:hover { transform: translateY(-4px); box-shadow: 0 10px 24px rgba(0,0,0,0.08) !important; }
        .news-thumb { height: 210px; object-fit: cover; width: 100%; }
        .vs-pagination-bar { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .75rem; padding: 1rem 0; margin-top: 2rem; border-top: 1px solid #e5e7eb; }
        .vs-pagination .page-link { color: #198754; border-radius: 8px !important; margin: 0 2px; }
        .vs-pagination .page-item.active .page-link { background-color: #00b207; border-color: #00b207; color: #fff; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

    <section class="py-5 bg-light border-bottom">
        <div class="container" style="width:75%;">
            <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                <div>
                    <h1 class="fw-bold mb-1">Tin Tức &amp; Cẩm Nang</h1>
                    <p class="text-muted mb-0">Cập nhật mẹo chọn rau củ tươi sạch, dinh dưỡng và ưu đãi mới nhất</p>
                </div>
                <form method="get" action="/news" class="d-flex gap-2" style="min-width:280px;">
                    <input type="text" name="keyword" value="${keyword}" class="form-control rounded-pill" placeholder="Tìm bài viết..." />
                    <button type="submit" class="btn btn-success rounded-pill px-3"><i class="fa-solid fa-search"></i></button>
                </form>
            </div>
        </div>
    </section>

    <section class="container py-5" style="width:75%;">
        <c:choose>
            <c:when test="${not empty newsList}">
                <div class="row g-4">
                    <c:forEach var="item" items="${newsList}">
                        <div class="col-lg-4 col-md-6">
                            <article class="card news-card border-0 shadow-sm h-100">
                                <a href="/news/${item.id}">
                                    <img src="${env}/resources/images/news/${item.thumbnail}" alt="${item.title}"
                                         class="news-thumb" onerror="this.src='${env}/customer/img/banner.png'">
                                </a>
                                <div class="card-body d-flex flex-column">
                                    <div class="small text-muted mb-2 d-flex align-items-center gap-3">
                                        <span><i class="fa-regular fa-calendar me-1 text-success"></i>${item.publishedAt != null ? item.publishedAt.toString().substring(0, 10) : ''}</span>
                                        <span><i class="fa-regular fa-eye me-1 text-success"></i>${item.viewCount}</span>
                                    </div>
                                    <h5 class="card-title fw-bold">
                                        <a href="/news/${item.id}" class="text-dark text-decoration-none">${item.title}</a>
                                    </h5>
                                    <p class="card-text text-muted small flex-grow-1">${item.summary}</p>
                                    <a href="/news/${item.id}" class="text-success fw-semibold text-decoration-none small mt-2">
                                        Đọc tiếp <i class="fa-solid fa-arrow-right ms-1"></i>
                                    </a>
                                </div>
                            </article>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5 bg-light rounded-3 border">
                    <i class="fa-regular fa-newspaper fa-3x text-muted mb-3 opacity-50"></i>
                    <h5 class="fw-bold">Chưa có bài viết tin tức nào</h5>
                    <p class="text-muted mb-0">Vui lòng quay lại sau để xem các bài viết mới nhất từ cửa hàng.</p>
                </div>
            </c:otherwise>
        </c:choose>

        <jsp:include page="/WEB-INF/views/common/pagination.jsp" />
    </section>

    <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
</body>
</html>
