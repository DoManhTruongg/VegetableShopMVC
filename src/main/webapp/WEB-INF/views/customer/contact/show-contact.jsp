<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<title>Thanh Toán</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<jsp:include page="/WEB-INF/views/customer/layout/css.jsp"></jsp:include>

</head>
<body>
	<jsp:include page="/WEB-INF/views/customer/layout/header.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/customer/layout/nav-bar.jsp"></jsp:include>

	<section
		style="background: url(${env}/customer/img/banner-detail.png) center/cover no-repeat; height:120px;"></section>



	<!-- SECTION: Contact -->

	<section class="contact-section">
		<div class="container">
			<div class="row g-4 align-items-stretch">
				<!-- Cột trái -->
				<div class="col-lg-4">
					<div class="contact-box d-flex flex-column justify-content-center">
						<a href="https://maps.app.goo.gl/EGohbpcGtczWUjjX8"
							target="_blank" class="contact-item"> <i
							class="fa-solid fa-location-dot" style="padding: 15px;"></i>
							<div style="padding: 15px;">
								<h6>Địa chỉ</h6>
								<p class="mb-0">Ngõ 80, Xuân Phương, Nam Từ Liêm Hà Nội</p>
							</div>
						</a> <a
							href="https://mail.google.com/mail/?view=cm&fs=1&to=altf4truongkk@gmail.com&su=Liên hệ từ khách hàng&body="
							class="contact-item"> <i class="fa-solid fa-envelope"
							style="padding: 15px;"></i>
							<div style="padding: 15px;">
								<h6>Email</h6>
								<p class="mb-0">
									altf4truongkk@gmail.com<br>domanhtruong2k5@gmail.com
								</p>
							</div>
						</a> <a href="https://zalo.me/0394675785"
							class="contact-item border-0"> <i class="fa-solid fa-phone"
							style="padding: 15px;"></i>
							<div style="padding: 15px;">
								<h6>Số điện thoại</h6>
								<p class="mb-0">
									0394675785<br>0123456789
								</p>
							</div>
						</a>
					</div>
				</div>

				<!-- Cột phải -->
				<div class="col-lg-8">
					<div class="contact-form">
						<h4>Hãy Liên Hệ Với Chúng Tôi!</h4>
						<p>Bạn muốn gửi lời chào hay cần hỗ trợ cho dự án của mình?
							Đừng ngần ngại liên hệ với chúng tôi để được giúp đỡ nhanh nhất.</p>

						<form>
							<div class="row g-3">
								<div class="col-md-6">
									<input type="text" class="form-control" placeholder="Họ và tên"
										required>
								</div>
								<div class="col-md-6">
									<input type="email" class="form-control"
										placeholder="Địa chỉ email" required>
								</div>
								<div class="col-12">
									<input type="text" class="form-control" placeholder="Lời nhắn"
										required>
								</div>
								<div class="col-12">
									<input type="text" class="form-control" placeholder="Chủ đề">
								</div>
								<div class="col-12 text-center mt-3">
									<button type="submit" class="btn">Gửi Tin Nhắn</button>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</section>


	<!-- Google Map -->
	<div>
		<iframe
			src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d17765.919194551403!2d105.81278576354232!3d20.59522586528681!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1svi!2s!4v1760240840355!5m2!1svi!2s"
			style="border: 0;" allowfullscreen="" loading="lazy"
			referrerpolicy="no-referrer-when-downgrade"></iframe>
	</div>


	<jsp:include page="/WEB-INF/views/customer/layout/footer.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/customer/layout/js.jsp"></jsp:include>
</body>
</html>
