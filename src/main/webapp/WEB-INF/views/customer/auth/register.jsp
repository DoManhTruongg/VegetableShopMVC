<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản - Vegetable Shop</title>
    <jsp:include page="/WEB-INF/views/customer/layout/css.jsp" />
</head>
<body>
    <jsp:include page="/WEB-INF/views/customer/layout/header.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp" />

    <section class="vs-auth-section">
        <div class="vs-auth-card wide">
            <div class="text-center mb-4">
                <div class="rounded-circle bg-success bg-opacity-10 text-success d-inline-flex align-items-center justify-content-center mb-2"
                     style="width:52px;height:52px;">
                    <i class="fa-solid fa-user-plus fs-4"></i>
                </div>
                <h3 class="fw-bold mb-1">Tạo tài khoản mới</h3>
                <p class="text-muted small mb-0">Đăng ký nhanh để mua sắm và nhận nhiều voucher ưu đãi</p>
            </div>

            <form:form id="registerForm" method="post" action="${pageContext.request.contextPath}/auth/register"
                       modelAttribute="userRegister" novalidate="novalidate">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <div class="row g-3">
                    <div class="col-md-6 vs-field-group">
                        <label for="firstName" class="form-label fw-semibold small">Họ <span class="text-danger">*</span></label>
                        <form:input path="firstName" id="firstName" cssClass="form-control" placeholder="VD: Nguyễn" />
                        <div class="vs-field-error"><form:errors path="firstName" /></div>
                    </div>

                    <div class="col-md-6 vs-field-group">
                        <label for="lastName" class="form-label fw-semibold small">Tên <span class="text-danger">*</span></label>
                        <form:input path="lastName" id="lastName" cssClass="form-control" placeholder="VD: Văn An" />
                        <div class="vs-field-error"><form:errors path="lastName" /></div>
                    </div>

                    <div class="col-12 vs-field-group">
                        <label for="regEmail" class="form-label fw-semibold small">Email <span class="text-danger">*</span></label>
                        <form:input path="email" id="regEmail" type="email" cssClass="form-control" placeholder="example@email.com" />
                        <div class="vs-field-error"><form:errors path="email" /></div>
                    </div>

                    <div class="col-12 vs-field-group">
                        <label for="phoneNum" class="form-label fw-semibold small">Số điện thoại <span class="text-danger">*</span></label>
                        <form:input path="phoneNum" id="phoneNum" type="tel" cssClass="form-control" placeholder="VD: 0912345678" />
                        <div class="vs-field-error"><form:errors path="phoneNum" /></div>
                    </div>

                    <div class="col-12 vs-field-group">
                        <label for="regPassword" class="form-label fw-semibold small">Mật khẩu <span class="text-danger">*</span></label>
                        <div class="vs-password-wrapper">
                            <form:input path="password" id="regPassword" type="password" cssClass="form-control"
                                        autocomplete="new-password" placeholder="Tối thiểu 8 ký tự (hoa, thường, số, ký tự đặc biệt)" />
                            <button type="button" class="vs-toggle-pwd" data-target="regPassword" aria-label="Hiện/ẩn mật khẩu">
                                <i class="fa-regular fa-eye"></i>
                            </button>
                        </div>
                        <div class="vs-strength-bar"><div class="vs-strength-fill" id="regStrengthFill"></div></div>
                        <div class="small mt-1" id="regStrengthText" style="min-height:1rem;"></div>
                        <div class="vs-field-error"><form:errors path="password" /></div>
                    </div>

                    <div class="col-12 vs-field-group">
                        <label for="confirmPassword" class="form-label fw-semibold small">Xác nhận mật khẩu <span class="text-danger">*</span></label>
                        <div class="vs-password-wrapper">
                            <form:input path="confirmPassword" id="confirmPassword" type="password" cssClass="form-control"
                                        autocomplete="new-password" placeholder="Nhập lại mật khẩu" />
                            <button type="button" class="vs-toggle-pwd" data-target="confirmPassword" aria-label="Hiện/ẩn mật khẩu">
                                <i class="fa-regular fa-eye"></i>
                            </button>
                        </div>
                        <div class="vs-field-error"><form:errors path="confirmPassword" /></div>
                    </div>
                </div>

                <button type="submit" class="btn vs-auth-submit w-100 mt-4">
                    <i class="fa-solid fa-user-check me-1"></i> Đăng ký tài khoản
                </button>
            </form:form>

            <p class="text-center small text-muted mt-4 mb-0">
                Đã có tài khoản?
                <a href="/auth/login" class="text-success fw-semibold text-decoration-none">Đăng nhập ngay</a>
            </p>
        </div>
    </section>

    <jsp:include page="/WEB-INF/views/customer/layout/footer.jsp" />
    <jsp:include page="/WEB-INF/views/customer/layout/js.jsp" />

    <script>
        (function() {
            const form = document.getElementById('registerForm');
            if (!form || !window.VSValidation) return;

            const firstName = document.getElementById('firstName');
            const lastName = document.getElementById('lastName');
            const email = document.getElementById('regEmail');
            const phone = document.getElementById('phoneNum');
            const password = document.getElementById('regPassword');
            const confirmPassword = document.getElementById('confirmPassword');

            // Highlight server-rendered Spring errors on load
            form.querySelectorAll('.vs-field-error').forEach(err => {
                if (err.textContent.trim().length > 0) {
                    const grp = err.closest('.vs-field-group');
                    const input = grp ? grp.querySelector('.form-control') : null;
                    if (input) input.classList.add('is-invalid');
                }
            });

            function vFirstName() {
                const v = firstName.value.trim();
                if (!v) return VSValidation.setFieldState(firstName, 'Họ không được để trống.');
                if (v.length > 50) return VSValidation.setFieldState(firstName, 'Họ không được vượt quá 50 ký tự.');
                if (!VSValidation.NAME_REGEX.test(v)) return VSValidation.setFieldState(firstName, 'Họ chỉ được chứa chữ cái và khoảng trắng.');
                return VSValidation.setFieldState(firstName, '');
            }

            function vLastName() {
                const v = lastName.value.trim();
                if (!v) return VSValidation.setFieldState(lastName, 'Tên không được để trống.');
                if (v.length > 50) return VSValidation.setFieldState(lastName, 'Tên không được vượt quá 50 ký tự.');
                if (!VSValidation.NAME_REGEX.test(v)) return VSValidation.setFieldState(lastName, 'Tên chỉ được chứa chữ cái và khoảng trắng.');
                return VSValidation.setFieldState(lastName, '');
            }

            function vEmail() {
                const v = email.value.trim();
                if (!v) return VSValidation.setFieldState(email, 'Email không được để trống.');
                if (v.length > 150) return VSValidation.setFieldState(email, 'Email không được vượt quá 150 ký tự.');
                if (!VSValidation.EMAIL_REGEX.test(v)) return VSValidation.setFieldState(email, 'Địa chỉ email không đúng định dạng.');
                return VSValidation.setFieldState(email, '');
            }

            function vPhone() {
                const v = phone.value.trim();
                if (!v) return VSValidation.setFieldState(phone, 'Số điện thoại không được để trống.');
                if (!VSValidation.VN_PHONE_REGEX.test(v)) return VSValidation.setFieldState(phone, 'Số điện thoại Việt Nam không hợp lệ (VD: 0912345678).');
                return VSValidation.setFieldState(phone, '');
            }

            function vPassword() {
                const v = password.value;
                VSValidation.updatePasswordStrength(v, 'regStrengthFill', 'regStrengthText');
                if (!v || !v.trim()) return VSValidation.setFieldState(password, 'Mật khẩu không được để trống.');
                if (v.length < 8) return VSValidation.setFieldState(password, 'Mật khẩu phải có tối thiểu 8 ký tự.');
                if (!VSValidation.STRONG_PWD_REGEX.test(v)) {
                    return VSValidation.setFieldState(password, 'Mật khẩu cần có chữ hoa, chữ thường, số và ký tự đặc biệt.');
                }
                return VSValidation.setFieldState(password, '');
            }

            function vConfirm() {
                const v = confirmPassword.value;
                if (!v) return VSValidation.setFieldState(confirmPassword, 'Vui lòng xác nhận lại mật khẩu.');
                if (v !== password.value) return VSValidation.setFieldState(confirmPassword, 'Mật khẩu xác nhận không trùng khớp.');
                return VSValidation.setFieldState(confirmPassword, '');
            }

            [
                [firstName, vFirstName],
                [lastName, vLastName],
                [email, vEmail],
                [phone, vPhone],
                [password, () => { vPassword(); if (confirmPassword.value) vConfirm(); }],
                [confirmPassword, vConfirm]
            ].forEach(([el, fn]) => {
                el.addEventListener('blur', fn);
                el.addEventListener('input', () => {
                    if (el === password || el === confirmPassword || el.classList.contains('is-invalid')) fn();
                });
            });

            form.addEventListener('submit', function(e) {
                firstName.value = firstName.value.trim();
                lastName.value = lastName.value.trim();
                email.value = email.value.trim();
                phone.value = phone.value.trim();

                const ok = [vFirstName(), vLastName(), vEmail(), vPhone(), vPassword(), vConfirm()].every(Boolean);
                if (!ok) {
                    e.preventDefault();
                    VSValidation.focusFirstInvalid(form);
                }
            });
        })();
    </script>
</body>
</html>
