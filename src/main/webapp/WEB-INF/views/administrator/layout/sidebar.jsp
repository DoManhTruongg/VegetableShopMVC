<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<div id="layoutSidenav_nav">
	<nav class="sb-sidenav accordion sb-sidenav-dark" id="sidenavAccordion">
		<div class="sb-sidenav-menu">
			<div class="nav">
				<div class="sb-sidenav-menu-heading">Core</div>

				<!-- Dashboard -->
				<a class="nav-link" href="/admin">
					<div class="sb-nav-link-icon"><i class="fas fa-tachometer-alt"></i></div>
					Dashboard
				</a>

				<!-- Users -->
				<a class="nav-link" href="/admin/users">
					<div class="sb-nav-link-icon"><i class="fas fa-user"></i></div>
					Users
				</a>

				<!-- Products -->
				<a class="nav-link collapsed" href="#" data-bs-toggle="collapse"
				   data-bs-target="#collapseProducts" aria-expanded="false"
				   aria-controls="collapseProducts">
					<div class="sb-nav-link-icon"><i class="fas fa-box"></i></div>
					Products
					<div class="sb-sidenav-collapse-arrow"><i class="fas fa-angle-down"></i></div>
				</a>
				<div class="collapse" id="collapseProducts" aria-labelledby="headingProducts"
				     data-bs-parent="#sidenavAccordion">
					<nav class="sb-sidenav-menu-nested nav">
						<a class="nav-link" href="/admin/products">All Products</a>
						<!-- Highlights Submenu -->
						<a class="nav-link collapsed" href="#" data-bs-toggle="collapse"
						   data-bs-target="#collapseHighlights" aria-expanded="false"
						   aria-controls="collapseHighlights">
							Highlights
							<div class="sb-sidenav-collapse-arrow"><i class="fas fa-angle-down"></i></div>
						</a>
						<div class="collapse" id="collapseHighlights" aria-labelledby="headingHighlights"
						     data-bs-parent="#collapseProducts">
							<nav class="sb-sidenav-menu-nested nav">
								<a class="nav-link" href="/admin/products/highlights/featured">Featured Products</a>
								<a class="nav-link" href="/admin/products/highlights/hot-deals">Hot Deals</a>
								<a class="nav-link" href="/admin/products/highlights/best-sellers">Best Sellers</a>
								<a class="nav-link" href="/admin/products/highlights/top-rated">Top Rated</a>
								<a class="nav-link" href="/admin/products/highlights/top-categories">Top Categories</a>
								<a class="nav-link" href="/admin/products/highlights/related">Related Products</a>
							</nav>
						</div>
					</nav>
				</div>

				<!-- Orders -->
				<a class="nav-link" href="/admin/orders">
					<div class="sb-nav-link-icon"><i class="fas fa-shopping-cart"></i></div>
					Orders
				</a>

				<!-- Slides -->
				<a class="nav-link" href="/admin/slides">
					<div class="sb-nav-link-icon"><i class="fas fa-images"></i></div>
					Slides
				</a>
			</div>
		</div>

		<div class="sb-sidenav-footer">
			<div class="small">Logged in as:</div>
			Vegetable Shop
		</div>
	</nav>
</div>
