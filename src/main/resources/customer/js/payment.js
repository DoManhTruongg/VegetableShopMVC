function formatVND(val) {
    return Number(val || 0).toLocaleString('vi-VN') + ' ₫';
}

function getCsrfHeaders() {
    const tokenMeta = document.querySelector('meta[name="_csrf"]');
    const headerMeta = document.querySelector('meta[name="_csrf_header"]');
    const headers = {};
    if (tokenMeta && headerMeta) {
        headers[headerMeta.content] = tokenMeta.content;
    }
    return headers;
}

function applyVoucher() {
    const input = document.getElementById('voucherCodeInput');
    const feedback = document.getElementById('voucherFeedback');
    const code = input ? input.value.trim() : '';
    if (!code) {
        feedback.className = 'small mt-1 text-danger';
        feedback.textContent = 'Vui lòng nhập mã giảm giá.';
        return;
    }

    const formData = new FormData();
    formData.append('code', code);

    fetch('/order/apply-voucher', {
        method: 'POST',
        headers: getCsrfHeaders(),
        body: formData
    })
        .then(res => res.json())
        .then(data => {
            document.getElementById('checkoutSubtotal').textContent = formatVND(data.subtotal);
            if (data.valid) {
                document.getElementById('hiddenVoucherCode').value = data.voucherCode;
                document.getElementById('checkoutDiscount').textContent = '-' + formatVND(data.discountAmount);
                document.getElementById('checkoutFinalTotal').textContent = formatVND(data.finalTotal);
                document.getElementById('removeVoucherBtn').classList.remove('d-none');
                document.getElementById('applyVoucherBtn').classList.add('d-none');
                input.readOnly = true;
                feedback.className = 'small mt-1 text-success fw-semibold';
                feedback.textContent = data.message + ' (Giảm ' + formatVND(data.discountAmount) + ')';
            } else {
                document.getElementById('hiddenVoucherCode').value = '';
                document.getElementById('checkoutDiscount').textContent = '0 ₫';
                document.getElementById('checkoutFinalTotal').textContent = formatVND(data.finalTotal);
                feedback.className = 'small mt-1 text-danger fw-semibold';
                feedback.textContent = data.message;
            }
        })
        .catch(() => {
            feedback.className = 'small mt-1 text-danger';
            feedback.textContent = 'Không thể kiểm tra mã giảm giá lúc này.';
        });
}

function removeVoucher() {
    fetch('/order/remove-voucher', {
        method: 'POST',
        headers: getCsrfHeaders()
    })
        .then(res => res.json())
        .then(data => {
            const input = document.getElementById('voucherCodeInput');
            input.value = '';
            input.readOnly = false;
            document.getElementById('hiddenVoucherCode').value = '';
            document.getElementById('checkoutSubtotal').textContent = formatVND(data.subtotal);
            document.getElementById('checkoutDiscount').textContent = '0 ₫';
            document.getElementById('checkoutFinalTotal').textContent = formatVND(data.finalTotal);
            document.getElementById('removeVoucherBtn').classList.add('d-none');
            document.getElementById('applyVoucherBtn').classList.remove('d-none');
            const feedback = document.getElementById('voucherFeedback');
            feedback.className = 'small mt-1 text-muted';
            feedback.textContent = data.message;
        });
}

function pickVoucher(code) {
    const input = document.getElementById('voucherCodeInput');
    if (input) {
        input.readOnly = false;
        input.value = code;
    }
    const modalEl = document.getElementById('voucherPickerModal');
    if (modalEl && window.bootstrap) {
        const modal = bootstrap.Modal.getInstance(modalEl);
        if (modal) modal.hide();
    }
    applyVoucher();
}

function submitOrder() {
    const form = document.getElementById('checkoutForm');
    if (!form) return;

    if (window.VSValidation) {
        let valid = true;
        form.querySelectorAll('input, textarea, select').forEach(input => {
            if (input.disabled || input.type === 'hidden' || input.type === 'radio') return;
            if (!VSValidation.validateGenericField(input)) valid = false;
        });
        if (!valid) {
            VSValidation.focusFirstInvalid(form);
            return;
        }
    } else if (!form.reportValidity()) {
        return;
    }

    const formData = new FormData(form);
    fetch('/order/checkout/final', {
        method: 'POST',
        body: formData
    })
        .then(res => res.text())
        .then(data => {
            if (data === 'SUCCESS') {
                Swal.fire({
                    icon: 'success',
                    title: 'Đặt hàng thành công!',
                    text: 'Cảm ơn bạn tin tưởng và đã đặt hàng tại Vegetable Shop.',
                    showConfirmButton: false,
                    timer: 2000
                }).then(() => {
                    const badge = document.getElementById('cartBadge');
                    const count = document.getElementById('cartCount');
                    if (badge) badge.textContent = '0';
                    if (count) count.textContent = '0';
                    window.location.href = '/order/history';
                });
            } else if (data === 'NOT_LOGGED_IN') {
                Swal.fire('Vui lòng đăng nhập để tiếp tục!');
            } else if (data === 'NO_ORDER') {
                Swal.fire('Giỏ hàng của bạn đang trống!');
            } else if (data.startsWith('VOUCHER_ERROR:')) {
                Swal.fire({
                    icon: 'warning',
                    title: 'Voucher không hợp lệ',
                    text: data.replace('VOUCHER_ERROR:', '')
                });
            } else {
                Swal.fire('Đã xảy ra lỗi khi đặt hàng!');
            }
        })
        .catch(() => Swal.fire('Lỗi kết nối đến máy chủ!'));
}
