<%@page contentType="text/html" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

			<!DOCTYPE html>
			<html lang="en">

			<head>
				<meta charset="UTF-8">
				<meta name="viewport" content="width=device-width, initial-scale=1.0">
				<title>Đăng kí người dùng</title>

				<%-- Include CSS & JS --%>
					<jsp:include page="/WEB-INF/views/customer/layout/login/css.jsp" />
					<jsp:include page="/WEB-INF/views/customer/layout/login/js.jsp" />
			</head>

			<body>

				<div class="login-container">
					<div class="login-card">
						<div class="login-header">
							<h2>Welcome</h2>
							<p>Tạo tài khoản</p>
						</div>

						<form:form class="login-form" id="loginForm" method="post"
							action="${pageContext.request.contextPath}/auth/register" modelAttribute="userRegister">
							<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
							<!-- First + Last Name -->
							<div class="row">
								<div class="col-md-6">
									<div class="form-group">
										<div class="input-wrapper">
											<form:input path="firstName" id="firstName" placeholder="First Name"
												required="true" cssClass="form-control" />
											<span class="focus-border"></span>
										</div>
										<form:errors path="firstName" cssClass="invalid-feedback" />
									</div>
								</div>

								<div class="col-md-6">
									<div class="form-group">
										<div class="input-wrapper">
											<form:input path="lastName" id="lastName" placeholder="Last Name"
												required="true" cssClass="form-control" />
											<span class="focus-border"></span>
										</div>
										<form:errors path="lastName" cssClass="invalid-feedback" />
									</div>
								</div>
							</div>

							<!-- Email -->
							<div class="form-group">
								<div class="input-wrapper">
									<c:set var="errorEmail">
										<form:errors path="email" cssClass="invalid-feedback" />
									</c:set>
									<form:input path="email"
										cssClass="form-control ${not empty errors['email'] ? 'is-invalid' : ''}"
										type="email" placeholder="Email" required="true" />
									<form:errors path="email" cssClass="invalid-feedback" />
								</div>
							</div>

							<!-- Password -->
							<div class="form-group">
								<div class="input-wrapper password-wrapper">
									<form:input path="password" placeholder="Password" required="true"
										autocomplete="current-password" type="password" cssClass="form-control" />
									<button type="button" class="password-toggle" id="passwordToggle"
										aria-label="Toggle password visibility" tabindex="-1">
										<span class="eye-icon" style="margin-top: 50%;"></span>
									</button>
								</div>
								<form:errors path="password" cssClass="invalid-feedback" />
							</div>

							<!-- Confirm Password -->
							<div class="form-group">
								<div class="input-wrapper password-wrapper">
									<c:set var="errorPassword">
										<form:errors path="confirmPassword" cssClass="invalid-feedback" />
									</c:set>
									<form:input path="confirmPassword" type="password" placeholder="Confirm Password"
										required="true"
										cssClass="form-control ${not empty errors['confirmPassword'] ? 'is-invalid' : ''}" />
									<span class="focus-border"></span>
									${errorPassword }
								</div>
							</div>

							<!-- Phone -->
							<div class="form-group">
								<div class="input-wrapper">
									<form:input path="phoneNum" id="phone" type="tel" placeholder="Phone Number"
										required="true" cssClass="form-control" />
									<span class="focus-border"></span>
								</div>
								<form:errors path="phoneNum" cssClass="invalid-feedback" />
							</div>

							<!-- Options -->
							<div class="form-options d-flex justify-content-between align-items-center">
								<label class="remember-wrapper mb-0"> <input type="checkbox" id="remember"
										name="remember"> <span class="checkbox-label"> <span class="checkmark"></span>
										Remember me
									</span>
								</label>
							</div>

							<!-- Submit -->
							<button type="submit" class="login-btn btn w-100 mt-3">
								<span class="btn-text">Sign up</span> <span class="btn-loader"></span>
							</button>

							<p class="text-center">
								<a href="/auth/login" class="text-secondary" style="text-decoration: none;">Bạn đã có
									tài khoản?</a>
							</p>

						</form:form>
					</div>
				</div>
			</body>

			</html>