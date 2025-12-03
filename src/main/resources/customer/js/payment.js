document.addEventListener("DOMContentLoaded", () => {
	const container = document.getElementById("orderItems");
	const subtotalEl = document.getElementById("subtotal");
	const totalEl = document.getElementById("total");
	const toast = document.getElementById("orderToast");
	const orderBtn = document.getElementById("placeOrder");
	const cart = JSON.parse(localStorage.getItem("cart")) || [
		{ name: "Ớt chuông xanh", price: 14000, quantity: 5, img: "./Img/Green-Capsicum.png" },
		{ name: "Ớt chuông đỏ", price: 14000, quantity: 1, img: "./Img/Red-Capsicum.png" },
	];
	function renderOrderItems() {
		container.innerHTML = "";
		let subtotal = 0;

		cart.forEach(item => {
			const itemTotal = item.price * item.quantity;
			subtotal += itemTotal;

			const div = document.createElement("div");
			div.classList.add("summary-item");
			div.innerHTML = `
        <div class="product-summary">
          <img src="${item.img}" alt="${item.name}" />
          <span>${item.name} x${item.quantity}</span>
        </div>
        <span>${itemTotal.toLocaleString()}₫</span>
      `;
			container.appendChild(div);
		});

		subtotalEl.innerText = `${subtotal.toLocaleString()}₫`;
		totalEl.innerText = `${subtotal.toLocaleString()}₫`;
	}

	renderOrderItems();
	orderBtn.addEventListener("click", e => {
		e.preventDefault();
		toast.classList.add("show");
		setTimeout(() => {
			toast.classList.remove("show");
		}, 2000);
		localStorage.removeItem("cart");
	});
});
function submitOrder() {
	const form = document.getElementById('checkoutForm');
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
					text: 'Cảm ơn bạn tin tưởng và đã đặt hàng.',
					showConfirmButton: false,
					timer: 2000
				}).then(() => {
					document.getElementById('cartBadge').textContent = '0';
					document.getElementById('cartCount').textContent = '0';
					window.location.href = '/home';
				});
			} else if (data === 'NOT_LOGGED_IN') {
				Swal.fire('Vui lòng đăng nhập để tiếp tục!');
			} else {
				Swal.fire('Đã xảy ra lỗi khi đặt hàng!');
			}
		})
		.catch(() => Swal.fire('Lỗi kết nối đến máy chủ!'));
}