<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

			<!DOCTYPE html>
			<html lang="en">

			<head>
				<meta charset="UTF-8">
				<meta name="viewport" content="width=device-width, initial-scale=1.0">
				<title>Login</title>
				<%-- Include CSS & JS --%>
					<jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
					<jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />
			</head>

			<body>
				<jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
				<section
					style="background: url(${env}/customer/img/banner-detail.png) center center/cover no-repeat; height: 120px;">
					<div aria-label="breadcrumb" class="container" style="width: 75%;"></div>
				</section>
				<section class="auth-section">
					<div class="auth-box">
						<h3>Đăng nhập</h3>
						<form method="post" action="/auth/login">
							<!-- Thông báo lỗi -->
							<c:if test="${param.error != null}">
								<div class="my-2 text-danger">Email hoặc mật khẩu không đúng.</div>
							</c:if>
							<c:if test="${param.logout != null}">
								<div class="my-2 text-success">Đăng xuất thành công.</div>
							</c:if>

							<div class="text-start">
								<input type="email" class="form-control" name="username" placeholder="Địa chỉ email"
									required>
							</div>

							<div class="text-start password-wrapper mt-2">
								<input type="password" class="form-control" name="password" id="password"
									placeholder="Mật khẩu" required>
								<i class="fa-regular fa-eye" id="togglePassword"></i>
							</div>

							<div class="d-flex justify-content-between align-items-center mb-4 mt-2">
								<div class="form-check">
									<input class="form-check-input" type="checkbox" id="remember" name="remember">
									<label class="form-check-label" for="remember">Ghi nhớ đăng nhập</label>
								</div>
								<div class="forgot">
									<a href="#">Quên mật khẩu?</a>
								</div>
							</div>

							<!-- CSRF token -->
							<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

							<button type="submit" class="btn btn-login w-100">Đăng nhập</button>
						</form>

						<p class="register-text">Chưa có tài khoản? <a href="/auth/registers">Đăng ký ngay</a></p>
					</div>
				</section>

				<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>
				<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
			</body>



			</html>