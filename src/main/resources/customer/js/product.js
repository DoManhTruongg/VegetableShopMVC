const countdown = document.getElementById('countdown');
const targetDate = new Date();
targetDate.setHours(targetDate.getHours() + 2); // ví dụ đếm ngược 2 giờ

function updateCountdown() {
	const now = new Date();
	const diff = targetDate - now;

	if (diff <= 0) {
		countdown.innerHTML = "Deal ended!";
		return;
	}

	const days = Math.floor(diff / (1000 * 60 * 60 * 24));
	const hours = Math.floor((diff / (1000 * 60 * 60)) % 24);
	const minutes = Math.floor((diff / (1000 * 60)) % 60);
	const seconds = Math.floor((diff / 1000) % 60);

	countdown.innerHTML = `
        ${String(days).padStart(2, '0')} :
        ${String(hours).padStart(2, '0')} :
        ${String(minutes).padStart(2, '0')} :
        ${String(seconds).padStart(2, '0')}
      `;
}

setInterval(updateCountdown, 1000);

document.addEventListener('DOMContentLoaded', function() {
	// ---- Kiểm tra phần tử tồn tại ----
	const pagination = document.getElementById('pagination');
	if (!pagination) {
		console.error('Element #pagination không tồn tại. Hãy thêm <ul id="pagination" class="pagination"></ul> vào DOM.');
		return;
	}

	// ---------- Cấu hình (chỉ khai báo 1 lần) ----------
	const totalPages = 21;
	let currentPage = 1;

	// ---------- Hàm render phân trang ----------
	function renderPagination() {
		pagination.innerHTML = '';

		// Prev
		const prev = document.createElement('li');
		prev.className = `page-item ${currentPage === 1 ? 'disabled' : ''}`;
		prev.innerHTML = `<a class="page-link" href="#" aria-label="Previous">&lt;</a>`;
		prev.addEventListener('click', function(e) {
			e.preventDefault();
			if (currentPage > 1) { currentPage--; renderPagination(); }
		});
		pagination.appendChild(prev);

		const range = 2; // hiển thị 2 số trước & sau trang hiện tại
		for (let i = 1; i <= totalPages; i++) {
			if (i === 1 || i === totalPages || (i >= currentPage - range && i <= currentPage + range)) {
				const li = document.createElement('li');
				li.className = `page-item ${i === currentPage ? 'active' : ''}`;
				li.innerHTML = `<a class="page-link" href="#">${i}</a>`;
				// gắn event cho anchor bên trong li
				const a = li.querySelector('a');
				a.addEventListener('click', function(e) {
					e.preventDefault();
					currentPage = i;
					renderPagination();
				});
				pagination.appendChild(li);
			} else if (i === currentPage - range - 1 || i === currentPage + range + 1) {
				const dots = document.createElement('li');
				dots.className = 'page-item';
				// dùng <span> thay vì <a> để tránh pointer events
				dots.innerHTML = `<span class="page-link dots">…</span>`;
				pagination.appendChild(dots);
			}
		}

		// Next
		const next = document.createElement('li');
		next.className = `page-item ${currentPage === totalPages ? 'disabled' : ''}`;
		next.innerHTML = `<a class="page-link" href="#" aria-label="Next">&gt;</a>`;
		next.addEventListener('click', function(e) {
			e.preventDefault();
			if (currentPage < totalPages) { currentPage++; renderPagination(); }
		});
		pagination.appendChild(next);
	}

	// render lần đầu
	renderPagination();
});