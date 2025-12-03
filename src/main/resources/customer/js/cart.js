document.addEventListener("DOMContentLoaded", function() {


	// 1️ Hàm format VND

	function formatVND(x) {
		return x.toLocaleString("vi-VN") + " ₫";
	}


	// 2️ Lấy CSRF token

	const csrfToken = document.querySelector('meta[name="_csrf"]').content;
	const csrfHeader = document.querySelector('meta[name="_csrf_header"]').content;

	// 3️ Lấy tất cả row

	let rows = Array.from(document.querySelectorAll("#cart-items tr"));
	const summarySubtotal = document.getElementById("summary-subtotal");
	const summaryTotal = document.getElementById("summary-total");


	// 4️ Cập nhật subtotal + tổng

	function updateSummary() {
		let total = 0;
		rows.forEach(r => {
			const qty = parseInt(r.querySelector('.qty-value').textContent);
			const price = parseInt(r.dataset.price);
			r.querySelector('.subtotal').textContent = formatVND(qty * price);
			total += qty * price;
			r.querySelector('.qty-decrease').disabled = qty <= 1;
		});
		summarySubtotal.textContent = formatVND(total);
		summaryTotal.textContent = formatVND(total);
	}


	// 5️ Gửi server cập nhật

	function updateServer(productId, qty) {
		fetch(`/products/cart/update/${productId}?quantity=${qty}`, {
			method: "POST",
			headers: {
				"X-Requested-With": "XMLHttpRequest",
				[csrfHeader]: csrfToken
			}
		})
			.then(res => {
				if (!res.ok) throw new Error("Lỗi server");
				return res.json();
			})
			.then(data => {
				console.log("✅ Server cập nhật:", data);
				if (data.sum !== undefined) {
					const badge = document.querySelector(".position-relative .badge");
					const orderCount = document.querySelector(".cart-info strong");

					if (badge) badge.textContent = data.sum;
					if (orderCount) orderCount.textContent = `${data.sum} Đơn`;
				}
			})
			.catch(err => console.error("❌ Không thể cập nhật:", err));
	}


	// 6️ Gán sự kiện cho từng row

	rows.forEach(r => {
		const productId = r.dataset.productId;
		const qtyElem = r.querySelector('.qty-value');
		const btnMinus = r.querySelector('.qty-decrease');
		const btnPlus = r.querySelector('.qty-increase');
		const btnRemove = r.querySelector('.remove-btn');

		// Giảm số lượng
		btnMinus.addEventListener("click", () => {
			let qty = parseInt(qtyElem.textContent);
			if (qty > 1) qty--;
			qtyElem.textContent = qty;
			btnMinus.disabled = qty === 1;
			updateSummary();
			updateServer(productId, qty);
		});

		// Tăng số lượng
		btnPlus.addEventListener("click", () => {
			let qty = parseInt(qtyElem.textContent);
			qty++;
			qtyElem.textContent = qty;
			btnMinus.disabled = false;
			updateSummary();
			updateServer(productId, qty);
		});

		// Xóa sản phẩm
		btnRemove.addEventListener("click", () => {
			fetch(`/products/delete-cart-product/${productId}`, {
				method: "POST",
				headers: {
					"X-Requested-With": "XMLHttpRequest",
					[csrfHeader]: csrfToken
				}
			})
				.then(res => res.json())
				.then(data => {
					r.remove();
					rows = rows.filter(row => row !== r);
					updateSummary();

					// ✅ Cập nhật lại badge và chữ "Đơn"
					const badge = document.querySelector(".position-relative .badge");
					const orderText = document.querySelector(".cart-info strong");

					if (badge) badge.textContent = data.sum || 0;
					if (orderText) orderText.textContent = `${data.sum || 0} Đơn`;
				})
				.catch(err => console.error("❌ Không thể xóa:", err));
		});
	});


	// 7️⃣ Khởi tạo tổng

	updateSummary();
});
let currentForm = null;

	function openCancelModal(form) {
	    currentForm = form;
	    document.getElementById('cancelModal').style.display = 'flex';
	}

	document.getElementById('closeModal').onclick = function() {
	    document.getElementById('cancelModal').style.display = 'none';
	    currentForm = null;
	};

	document.getElementById('confirmCancel').onclick = function() {
	    if(currentForm) currentForm.submit();
	    document.getElementById('cancelModal').style.display = 'none';
	};



