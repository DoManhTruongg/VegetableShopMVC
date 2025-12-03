<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="utf-8" />
                <title>Lịch sử mua hàng</title>
                <meta name="viewport" content="width=device-width, initial-scale=1" />
                <jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>
            </head>

            <body>
                <jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
                <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>

                <section
                    style="background: url(${env}/customer/img/banner-detail.png) center center/cover no-repeat; height: 120px;">
                    <div aria-label="breadcrumb" class="container" style="width: 75%;"></div>
                </section>

                <section class="error-section">
                    <div class="error-container">
                        <img src="/customer/img/404.png" alt="404 illustration" class="error-img">

                        <h1>Oops! Page not found</h1>
                        <p>Trang bạn đang tìm có thể đã bị xóa, thay đổi địa chỉ hoặc chưa bao giờ tồn tại.</p>

                        <a href="home.html" class="btn-home">← Quay lại Trang chủ</a>
                    </div>
                </section>

                <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>
                <jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
            </body>

            </html>