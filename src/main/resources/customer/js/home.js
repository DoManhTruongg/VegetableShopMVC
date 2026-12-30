$(document).ready(function() {
	// Hero slider
	if ($('.hero-slider').length && $.fn.slick) {
		$('.hero-slider').slick({
			dots: true,
			infinite: true,
			speed: 700,
			slidesToShow: 1,
			slidesToScroll: 1,
			autoplay: true,
			autoplaySpeed: 4000,
			arrows: false,
			pauseOnHover: true
		});
	}

	// Featured Product Swiper (responsive columns, no overflow)
	if (document.querySelector(".mySwiper") && typeof Swiper !== 'undefined') {
		new Swiper(".mySwiper", {
			slidesPerView: 1,
			spaceBetween: 16,
			loop: false,
			autoplay: {
				delay: 3500,
				disableOnInteraction: false
			},
			breakpoints: {
				576: { slidesPerView: 2, spaceBetween: 16 },
				768: { slidesPerView: 3, spaceBetween: 18 },
				992: { slidesPerView: 4, spaceBetween: 20 },
				1200: { slidesPerView: 4, spaceBetween: 22 }
			}
		});
	}

	// Testimonial slider
	if ($('.testimonial-slider').length && $.fn.slick) {
		$('.testimonial-slider').slick({
			slidesToShow: 3,
			slidesToScroll: 1,
			autoplay: true,
			autoplaySpeed: 3500,
			arrows: false,
			dots: false,
			responsive: [
				{ breakpoint: 992, settings: { slidesToShow: 2 } },
				{ breakpoint: 768, settings: { slidesToShow: 1 } }
			]
		});
		$('.prev-arrow').on('click', function() { $('.testimonial-slider').slick('slickPrev'); });
		$('.next-arrow').on('click', function() { $('.testimonial-slider').slick('slickNext'); });
	}
});

// Top Category horizontal scroll
document.addEventListener("DOMContentLoaded", () => {
	const wrapper = document.querySelector("#categoryWrapper");
	const slider = document.querySelector("#categorySlider");
	const nextBtn = document.querySelector(".category-next");
	const prevBtn = document.querySelector(".category-prev");
	if (!wrapper || !slider || !nextBtn || !prevBtn) return;

	function getScrollAmount() {
		const first = slider.querySelector(".category-box");
		if (!first) return wrapper.clientWidth * 0.8;
		const itemWidth = first.getBoundingClientRect().width;
		const gap = parseFloat(getComputedStyle(slider).gap) || 16;
		return (itemWidth + gap) * 2;
	}

	nextBtn.addEventListener("click", () => wrapper.scrollBy({ left: getScrollAmount(), behavior: "smooth" }));
	prevBtn.addEventListener("click", () => wrapper.scrollBy({ left: -getScrollAmount(), behavior: "smooth" }));
});
