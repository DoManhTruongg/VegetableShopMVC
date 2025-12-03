<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<meta name="viewport"
    content="width=device-width, initial-scale=1, shrink-to-fit=no" />
<title>Related Products - SB Admin</title>
<jsp:include page="/WEB-INF/views/administrator/layout/css.jsp"></jsp:include>
<jsp:include page="/WEB-INF/views/administrator/layout/js.jsp"></jsp:include>
</head>
<body class="sb-nav-fixed">
    <jsp:include page="/WEB-INF/views/administrator/layout/header.jsp"></jsp:include>
    <div id="layoutSidenav">
        <jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp"></jsp:include>
        <div id="layoutSidenav_content">
            <main>
                <div class="container-fluid px-4">
                    <h1 class="mt-4">Related Products</h1>
                    <ol class="breadcrumb mb-4">
                        <li class="breadcrumb-item active">Related Products</li>
                    </ol>

                    <div class="d-flex justify-content-between mb-3">
                        <h3>Table Related Products</h3>
                        <a href="/admin/products/highlights/related/create"
                            class="btn btn-primary">Add Related Product</a>
                    </div>

                    <table class="table table-bordered table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Product Name</th>
                                <th>Highlight Type</th>
                                <th>Display Order</th>
                                <th>Note</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="highlight" items="${relatedProducts}">
                                <tr>
                                    <td>${highlight.id}</td>
                                    <td>${highlight.product.name}</td>
                                    <td>${highlight.highlightType}</td>
                                    <td>${highlight.displayOrder}</td>
                                    <td>${highlight.note}</td>
                                    <td>
                                        <a class="btn btn-success btn-sm"
                                            href="/admin/products/highlights/related/views/${highlight.id}">View</a>
                                        <a class="btn btn-warning btn-sm mx-1"
                                            href="/admin/products/highlights/related/updates/${highlight.id}">Update</a>
                                        <button type="button" class="btn btn-danger btn-sm"
                                            data-bs-toggle="modal"
                                            data-bs-target="#deleteModal-${highlight.id}">Delete</button>

                                        <!-- Modal Delete -->
                                        <div class="modal fade" id="deleteModal-${highlight.id}"
                                            tabindex="-1"
                                            aria-labelledby="deleteModalLabel-${highlight.id}"
                                            aria-hidden="true">
                                            <div class="modal-dialog">
                                                <div class="modal-content">
                                                    <div class="modal-header">
                                                        <h5 class="modal-title"
                                                            id="deleteModalLabel-${highlight.id}">Confirm Delete</h5>
                                                        <button type="button" class="btn-close"
                                                            data-bs-dismiss="modal" aria-label="Close"></button>
                                                    </div>
                                                    <div class="modal-body">
                                                        Are you sure you want to delete 
                                                        <strong>${highlight.product.name}</strong>?
                                                    </div>
                                                    <div class="modal-footer">
                                                        <button type="button" class="btn btn-secondary"
                                                            data-bs-dismiss="modal">Cancel</button>
                                                        <a
                                                            href="/admin/products/highlights/related/deletes/${highlight.id}"
                                                            class="btn btn-danger">Delete</a>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp"></jsp:include>
        </div>
    </div>
</body>
</html>
