<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>${news.title} - Vegetable Shop</title>
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
    <style>
        .article-content { font-size: 1.05rem; line-height: 1.85; color: #334155; }
        .article-content img { max-width: 100%; height: auto; border-radius: 10px; margin: 1rem 0; }
        .article-content h2, .article-content h3 { margin-top: 1.5rem; font-weight: 700; color: #0f172a; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

    <section class="container py-5" style="width:75%;">
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="/home" class="text-success text-decoration-none">Trang chủ</a></li>
                <li class="breadcrumb-item"><a href="/news" class="text-success text-decoration-none">Tin tức</a></li>
                <li class="breadcrumb-item active text-truncate" style="max-width:300px;">${news.title}</li>
            </ol>
        </nav>

        <div class="row g-4">
            <div class="col-lg-8">
                <article class="bg-white rounded-3 shadow-sm border p-4 p-md-5">
                    <h1 class="fw-bold mb-3">${news.title}</h1>
                    <div class="d-flex flex-wrap gap-3 text-muted small mb-4 pb-3 border-bottom">
                        <span><i class="fa-regular fa-user text-success me-1"></i>${news.author}</span>
                        <span><i class="fa-regular fa-calendar text-success me-1"></i>${news.publishedAt != null ? news.publishedAt.toString().replace('T', ' ') : ''}</span>
                        <span><i class="fa-regular fa-eye text-success me-1"></i>${news.viewCount} lượt xem</span>
                    </div>

                    <c:if test="${not empty news.thumbnail}">
                        <img src="${env}/resources/images/news/${news.thumbnail}" alt="${news.title}"
                             class="img-fluid rounded-3 mb-4 w-100" style="max-height:420px;object-fit:cover;">
                    </c:if>

                    <c:if test="${not empty news.summary}">
                        <p class="lead fw-semibold text-secondary mb-4">${news.summary}</p>
                    </c:if>

                    <div class="article-content">
                        <c:out value="${news.content}" escapeXml="false" />
                    </div>

                    <div class="mt-5 pt-3 border-top">
                        <a href="/news" class="btn btn-outline-success rounded-pill px-4">
                            <i class="fa-solid fa-arrow-left me-2"></i>Quay lại danh sách tin tức
                        </a>
                    </div>
                </article>
            </div>

            <div class="col-lg-4">
                <div class="bg-white rounded-3 shadow-sm border p-4">
                    <h5 class="fw-bold mb-3 pb-2 border-bottom">
                        <i class="fa-solid fa-newspaper text-success me-2"></i>Bài viết liên quan
                    </h5>
                    <c:forEach var="rel" items="${relatedNews}">
                        <a href="/news/${rel.id}" class="d-flex gap-3 text-decoration-none text-dark mb-3 pb-3 border-bottom">
                            <img src="${env}/resources/images/news/${rel.thumbnail}" alt="${rel.title}"
                                 class="rounded" style="width:80px;height:64px;object-fit:cover;flex-shrink:0;"
                                 onerror="this.src='${env}/customer/img/banner.png'">
                            <div>
                                <div class="fw-semibold small mb-1">${rel.title}</div>
                                <div class="text-muted" style="font-size:0.75rem;">
                                    <i class="fa-regular fa-calendar me-1"></i>${rel.publishedAt != null ? rel.publishedAt.toString().substring(0, 10) : ''}
                                </div>
                            </div>
                        </a>
                    </c:forEach>
                    <c:if test="${empty relatedNews}">
                        <p class="text-muted small mb-0">Chưa có bài viết liên quan khác.</p>
                    </c:if>
                </div>
            </div>
        </div>
    </section>

    <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
</body>
</html>
