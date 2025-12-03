document.addEventListener('DOMContentLoaded', () => {
	const thumbs = document.querySelectorAll('.thumb');
	const mainImage = document.querySelector('.main-preview');
	thumbs.forEach(thumb => {
		thumb.addEventListener('click', () => {
			const fullSrc = thumb.getAttribute('data-full');
			mainImage.style.opacity = 0;
			setTimeout(() => {
				mainImage.src = fullSrc;
				mainImage.style.opacity = 1;
			}, 150)
			document.querySelector('.thumb.active')?.classList.remove('active');
			thumb.classList.add('active');
		});
	});


	// Reviews
});
$(document).ready(function() {

	const decreaseBtn = document.getElementById('decreaseBtn');
	const increaseBtn = document.getElementById('increaseBtn');
	const quantityInput = document.getElementById('quantityInput');
	const addToCartBtn = document.getElementById('addToCartBtn');

	decreaseBtn.addEventListener('click', () => {
		let value = parseInt(quantityInput.value);
		if (value > 1) {
			quantityInput.value = value - 1;
		}
	});

	increaseBtn.addEventListener('click', () => {
		let value = parseInt(quantityInput.value);
		quantityInput.value = value + 1;
	});



	const swiper = new Swiper(".mySwiper", {
		slidesPerView: 5,
		loop: true,
		speed: 4000,
		allowTouchMove: true,
		autoplay: {
			delay: 0,
			disableOnInteraction: false,
		},
		breakpoints: {
			1200: { slidesPerView: 5 },
			992: { slidesPerView: 4 },
			768: { slidesPerView: 2 },
			576: { slidesPerView: 1 },
		},
	});

	function animateProgress() {
		$(".progress-bar-underline")
			.stop(true)
			.css({ width: "0%" })
			.animate({ width: "100%" }, 4000, "linear", animateProgress);
	}
	animateProgress();
});

document.addEventListener("DOMContentLoaded", function() {
	const messageBox = document.getElementById("cartMessage");

	document.querySelectorAll(".addToCartForm").forEach(form => {
		form.addEventListener("submit", function(event) {
			event.preventDefault();

			const actionUrl = form.action;
			const tokenMeta = document.querySelector("meta[name='_csrf']");
			const headerMeta = document.querySelector("meta[name='_csrf_header']");
			const token = tokenMeta ? tokenMeta.getAttribute("content") : "";
			const header = headerMeta ? headerMeta.getAttribute("content") : "";

			const formData = new FormData(form);

			fetch(actionUrl, {
				method: "POST",
				headers: {
					[header]: token
				},
				body: formData
			})
				.then(response => {
					if (response.status === 403) {
						showMessage("⚠️ Bạn chưa đăng nhập!", true);
						return;
					}
					return response.json();
				})
				.then(data => {
					if (!data) return;

					// ✅ Hiện thông báo
					showMessage("✅ " + (data.message || "Đã thêm sản phẩm vào giỏ hàng!"));

					// ✅ Cập nhật cả badge và cart-info
					const badge = document.getElementById("cartBadge");
					const count = document.getElementById("cartCount");

					// Nếu backend trả về totalQuantity thì dùng, nếu không thì +1
					let newValue;
					if (data.totalQuantity !== undefined) {
						newValue = data.totalQuantity;
					} else {
						const current = parseInt(badge?.textContent || count?.textContent || "0");
						newValue = current + 1;
					}

					if (badge) badge.textContent = newValue;
					if (count) count.textContent = newValue;
				})
				.catch(() => showMessage("❌ Lỗi! Vui lòng thử lại.", true));
		});
	});

	function showMessage(text, isError = false) {
		messageBox.textContent = text;
		messageBox.style.backgroundColor = isError ? "#f44336" : "#00d307";
		messageBox.style.display = "block";
		setTimeout(() => (messageBox.style.display = "none"), 3000);
	}
});
