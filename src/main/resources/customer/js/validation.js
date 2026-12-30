/**
 * Vegetable Shop - Reusable Frontend Validation (Vietnamese)
 * Handles inline errors, live clearing, auto-focus first invalid input,
 * password visibility toggles, password strength meter, VN phone & email checks.
 */
(function (window) {
    'use strict';

    const EMAIL_REGEX = /^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$/;
    const VN_PHONE_REGEX = /^(0|\+84)(3|5|7|8|9)[0-9]{8}$/;
    const STRONG_PWD_REGEX = /^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!*()_.\-]).{8,}$/;
    const NAME_REGEX = /^[\p{L}\s'.\-]+$/u;

    function getErrorContainer(input) {
        const wrapper = input.closest('.vs-field-group') || input.parentElement;
        if (!wrapper) return null;
        let err = wrapper.querySelector(':scope > .vs-field-error');
        if (!err && input.parentElement && input.parentElement.classList.contains('vs-password-wrapper')) {
            const outer = input.parentElement.parentElement;
            err = outer ? outer.querySelector(':scope > .vs-field-error') : null;
        }
        return err;
    }

    function ensureErrorContainer(input) {
        let err = getErrorContainer(input);
        if (err) return err;
        err = document.createElement('div');
        err.className = 'vs-field-error';
        if (input.parentElement && input.parentElement.classList.contains('vs-password-wrapper')) {
            input.parentElement.insertAdjacentElement('afterend', err);
        } else {
            input.insertAdjacentElement('afterend', err);
        }
        return err;
    }

    function setFieldState(input, message) {
        const err = ensureErrorContainer(input);
        if (message) {
            input.classList.add('is-invalid');
            input.classList.remove('is-valid');
            err.textContent = message;
            return false;
        } else {
            input.classList.remove('is-invalid');
            if (input.value.trim().length > 0) {
                input.classList.add('is-valid');
            } else {
                input.classList.remove('is-valid');
            }
            err.textContent = '';
            return true;
        }
    }

    function togglePasswordVisibility(btn) {
        const targetId = btn.getAttribute('data-target');
        const input = document.getElementById(targetId);
        if (!input) return;
        const icon = btn.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            if (icon) { icon.classList.remove('fa-eye'); icon.classList.add('fa-eye-slash'); }
        } else {
            input.type = 'password';
            if (icon) { icon.classList.remove('fa-eye-slash'); icon.classList.add('fa-eye'); }
        }
    }

    function updatePasswordStrength(password, barId, textId) {
        const bar = document.getElementById(barId);
        const text = document.getElementById(textId);
        if (!bar || !text) return;

        let score = 0;
        if (!password) {
            bar.style.width = '0%';
            bar.style.backgroundColor = '#e5e7eb';
            text.textContent = '';
            return;
        }
        if (password.length >= 8) score++;
        if (/[a-z]/.test(password)) score++;
        if (/[A-Z]/.test(password)) score++;
        if (/\d/.test(password)) score++;
        if (/[@#$%^&+=!*()_.\-]/.test(password)) score++;

        const levels = [
            { pct: '20%', color: '#dc3545', label: 'Rất yếu' },
            { pct: '40%', color: '#fd7e14', label: 'Yếu' },
            { pct: '60%', color: '#ffc107', label: 'Trung bình' },
            { pct: '80%', color: '#20c997', label: 'Khá mạnh' },
            { pct: '100%', color: '#00B207', label: 'Rất mạnh' }
        ];
        const lvl = levels[Math.max(0, score - 1)];
        bar.style.width = lvl.pct;
        bar.style.backgroundColor = lvl.color;
        text.textContent = 'Độ mạnh: ' + lvl.label;
        text.style.color = lvl.color;
    }

    function focusFirstInvalid(form) {
        const first = form.querySelector('.is-invalid');
        if (first) {
            first.focus();
            first.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        // Bind all password toggle buttons
        document.querySelectorAll('.vs-toggle-pwd').forEach(btn => {
            btn.addEventListener('click', () => togglePasswordVisibility(btn));
        });

        // Generic data-validate-form binding for checkout & admin forms
        document.querySelectorAll('form[data-vs-validate]').forEach(form => {
            form.setAttribute('novalidate', 'novalidate');
            const inputs = form.querySelectorAll('input, textarea, select');
            inputs.forEach(input => {
                input.addEventListener('input', () => {
                    if (input.classList.contains('is-invalid')) {
                        validateGenericField(input);
                    }
                });
                input.addEventListener('blur', () => {
                    if (input.value.trim().length > 0 || input.hasAttribute('required')) {
                        validateGenericField(input);
                    }
                });
            });

            form.addEventListener('submit', function (e) {
                let allValid = true;
                inputs.forEach(input => {
                    if (input.disabled || input.type === 'hidden' || input.type === 'file') return;
                    if (!validateGenericField(input)) {
                        allValid = false;
                    }
                });
                if (!allValid) {
                    e.preventDefault();
                    e.stopPropagation();
                    focusFirstInvalid(form);
                }
            });
        });
    });

    function validateGenericField(input) {
        const label = input.getAttribute('data-label') || 'Trường này';
        const val = (input.value || '').trim();
        if (input.hasAttribute('required') && !val) {
            return setFieldState(input, label + ' không được để trống.');
        }
        if (!val) {
            return setFieldState(input, '');
        }
        const minLen = parseInt(input.getAttribute('minlength'), 10);
        if (!isNaN(minLen) && val.length < minLen) {
            return setFieldState(input, label + ' phải có ít nhất ' + minLen + ' ký tự.');
        }
        const maxLen = parseInt(input.getAttribute('maxlength'), 10);
        if (!isNaN(maxLen) && val.length > maxLen) {
            return setFieldState(input, label + ' không được vượt quá ' + maxLen + ' ký tự.');
        }
        if (input.type === 'email' && !EMAIL_REGEX.test(val)) {
            return setFieldState(input, 'Địa chỉ email không đúng định dạng.');
        }
        if (input.getAttribute('data-rule') === 'phone' && !VN_PHONE_REGEX.test(val)) {
            return setFieldState(input, 'Số điện thoại Việt Nam không hợp lệ (VD: 0912345678).');
        }
        if (input.type === 'number') {
            const num = parseFloat(val);
            if (isNaN(num)) return setFieldState(input, label + ' phải là số hợp lệ.');
            const min = input.getAttribute('min');
            if (min !== null && min !== '' && num < parseFloat(min)) {
                return setFieldState(input, label + ' phải lớn hơn hoặc bằng ' + min + '.');
            }
            const max = input.getAttribute('max');
            if (max !== null && max !== '' && num > parseFloat(max)) {
                return setFieldState(input, label + ' không được lớn hơn ' + max + '.');
            }
        }
        return setFieldState(input, '');
    }

    window.VSValidation = {
        EMAIL_REGEX,
        VN_PHONE_REGEX,
        STRONG_PWD_REGEX,
        NAME_REGEX,
        setFieldState,
        focusFirstInvalid,
        updatePasswordStrength,
        validateGenericField
    };
})(window);
