$(document).ready(function() {
	// Hero slider
	$('.hero-slider').slick({
		dots: true,
		infinite: true,
		speed: 900,
		slidesToShow: 1,
		slidesToScroll: 1,
		autoplay: true,
		autoplaySpeed: 3500,
		fade: false,
		cssEase: 'ease-in-out',
		arrows: false,
		pauseOnHover: false
	});

	// --- Featured Product Swiper ---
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

	// Thanh xanh chạy đều theo slider
	function animateProgress() {
		$(".progress-bar-underline")
			.stop(true)
			.css({ width: "0%" })
			.animate({ width: "100%" }, 4000, "linear", animateProgress);
	}
	animateProgress();

	// Hamburger menu
	const hamburgerBtn = document.createElement("button");
	hamburgerBtn.classList.add("hamburger");
	hamburgerBtn.innerHTML = '<span></span><span></span><span></span>';
	const headerLeft = document.querySelector("header .d-flex.align-items-center");
	headerLeft.appendChild(hamburgerBtn);

	const navbar = document.querySelector("nav.navbar");

	hamburgerBtn.addEventListener("click", () => {
		navbar.classList.toggle("show");
	});


});
// Top Category
document.addEventListener("DOMContentLoaded", () => {
	const wrapper = document.querySelector("#categoryWrapper");
	const slider = document.querySelector("#categorySlider");
	const nextBtn = document.querySelector(".category-next");
	const prevBtn = document.querySelector(".category-prev");

	if (!wrapper || !slider || !nextBtn || !prevBtn) {
		console.error("Không tìm thấy phần tử category slider.");
		return;
	}

	const visibleItems = 4;

	function getScrollAmount() {
		const first = slider.querySelector(".category-box");
		if (!first) return wrapper.clientWidth;
		const itemWidth = first.getBoundingClientRect().width;
		const gap = parseFloat(getComputedStyle(slider).gap) || 0;
		return (itemWidth + gap) * visibleItems;
	}

	nextBtn.addEventListener("click", () => {
		wrapper.scrollBy({ left: getScrollAmount(), behavior: "smooth" });
	});

	prevBtn.addEventListener("click", () => {
		wrapper.scrollBy({ left: -getScrollAmount(), behavior: "smooth" });
	});
});

$(document).ready(function() {
	$('.testimonial-slider').slick({
		slidesToShow: 3,
		slidesToScroll: 1,
		autoplay: true,
		autoplaySpeed: 3000,
		arrows: false,
		dots: false,
		responsive: [
			{ breakpoint: 992, settings: { slidesToShow: 2 } },
			{ breakpoint: 768, settings: { slidesToShow: 1 } }
		]
	});

	$('.prev-arrow').on('click', function() { $('.testimonial-slider').slick('slickPrev'); });
	$('.next-arrow').on('click', function() { $('.testimonial-slider').slick('slickNext'); });
});




