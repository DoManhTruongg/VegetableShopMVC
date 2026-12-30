<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Vegetable Shop</title>
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
</head>
<body>
    <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

    <section class="vs-auth-section">
        <div class="vs-auth-card">
            <div class="text-center mb-4">
                <div class="rounded-circle bg-success bg-opacity-10 text-success d-inline-flex align-items-center justify-content-center mb-2"
                     style="width:52px;height:52px;">
                    <i class="fa-solid fa-leaf fs-4"></i>
                </div>
                <h3 class="fw-bold mb-1">Đăng nhập</h3>
                <p class="text-muted small mb-0">Chào mừng bạn quay lại Vegetable Shop</p>
            </div>

            <c:if test="${not empty registerSuccess}">
                <div class="alert alert-success small py-2 mb-3">
                    <i class="fa-solid fa-circle-check me-1"></i>${registerSuccess}
                </div>
            </c:if>
            <c:if test="${param.error != null}">
                <div class="alert alert-danger small py-2 mb-3">
                    <i class="fa-solid fa-circle-exclamation me-1"></i>Email hoặc mật khẩu không chính xác. Vui lòng thử lại.
                </div>
            </c:if>
            <c:if test="${param.locked != null}">
                <div class="alert alert-warning small py-2 mb-3">
                    <i class="fa-solid fa-lock me-1"></i>Tài khoản của bạn hiện đang bị tạm khóa. Vui lòng liên hệ quản trị viên.
                </div>
            </c:if>
            <c:if test="${param.logout != null}">
                <div class="alert alert-success small py-2 mb-3">
                    <i class="fa-solid fa-circle-check me-1"></i>Bạn đã đăng xuất thành công.
                </div>
            </c:if>

            <form id="loginForm" method="post" action="/auth/login" novalidate>
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <div class="mb-3 vs-field-group">
                    <label for="loginUsername" class="form-label fw-semibold small">Email <span class="text-danger">*</span></label>
                    <input type="email" class="form-control" id="loginUsername" name="username"
                           placeholder="example@email.com" autocomplete="username" required />
                    <div class="vs-field-error"></div>
                </div>

                <div class="mb-3 vs-field-group">
                    <label for="loginPassword" class="form-label fw-semibold small">Mật khẩu <span class="text-danger">*</span></label>
                    <div class="vs-password-wrapper">
                        <input type="password" class="form-control" id="loginPassword" name="password"
                               placeholder="Nhập mật khẩu" autocomplete="current-password" required />
                        <button type="button" class="vs-toggle-pwd" data-target="loginPassword" aria-label="Hiện/ẩn mật khẩu">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                    <div class="vs-field-error"></div>
                </div>

                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="remember" name="remember">
                        <label class="form-check-label small" for="remember">Ghi nhớ đăng nhập</label>
                    </div>
                    <a href="/home/contact" class="small text-success text-decoration-none">Cần hỗ trợ?</a>
                </div>

                <button type="submit" class="btn vs-auth-submit w-100">
                    <i class="fa-solid fa-right-to-bracket me-1"></i> Đăng nhập
                </button>
            </form>

            <p class="text-center small text-muted mt-4 mb-0">
                Chưa có tài khoản?
                <a href="/auth/registers" class="text-success fw-semibold text-decoration-none">Đăng ký ngay</a>
            </p>
        </div>
    </section>

    <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />

    <script>
        (function() {
            const form = document.getElementById('loginForm');
            const emailInput = document.getElementById('loginUsername');
            const pwdInput = document.getElementById('loginPassword');
            if (!form || !window.VSValidation) return;

            function validateEmail() {
                const val = emailInput.value.trim();
                if (!val) return VSValidation.setFieldState(emailInput, 'Vui lòng nhập địa chỉ email.');
                if (!VSValidation.EMAIL_REGEX.test(val)) return VSValidation.setFieldState(emailInput, 'Địa chỉ email không đúng định dạng.');
                return VSValidation.setFieldState(emailInput, '');
            }

            function validatePassword() {
                const val = pwdInput.value;
                if (!val || val.trim().length === 0) {
                    return VSValidation.setFieldState(pwdInput, 'Vui lòng nhập mật khẩu (không chỉ chứa khoảng trắng).');
                }
                return VSValidation.setFieldState(pwdInput, '');
            }

            emailInput.addEventListener('blur', () => { emailInput.value = emailInput.value.trim(); validateEmail(); });
            emailInput.addEventListener('input', () => { if (emailInput.classList.contains('is-invalid')) validateEmail(); });
            pwdInput.addEventListener('blur', validatePassword);
            pwdInput.addEventListener('input', () => { if (pwdInput.classList.contains('is-invalid')) validatePassword(); });

            form.addEventListener('submit', function(e) {
                emailInput.value = emailInput.value.trim();
                const ok1 = validateEmail();
                const ok2 = validatePassword();
                if (!ok1 || !ok2) {
                    e.preventDefault();
                    VSValidation.focusFirstInvalid(form);
                }
            });
        })();
    </script>
</body>
</html>
