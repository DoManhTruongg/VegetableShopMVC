<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Chi Tiết Người Dùng - Vegetable Shop Admin</title>
    <jsp:include page="/WEB-INF/views/administrator/layout/css.jsp" />
</head>
<body class="sb-nav-fixed">
    <jsp:include page="/WEB-INF/views/administrator/layout/header.jsp" />
    <div id="layoutSidenav">
        <jsp:include page="/WEB-INF/views/administrator/layout/sidebar.jsp" />
        <div id="layoutSidenav_content">
            <main>
                <div class="container-fluid px-3 px-md-4">
                    <div class="vs-page-header">
                        <h1 class="vs-page-title">Chi Tiết Người Dùng #${user.id}</h1>
                        <div class="d-flex gap-2">
                            <a href="/admin/users/update/${user.id}" class="btn btn-warning btn-sm rounded-pill px-3"><i class="fas fa-pen me-1"></i> Chỉnh sửa</a>
                            <a href="/admin/users" class="btn btn-outline-secondary btn-sm rounded-pill px-3"><i class="fas fa-arrow-left me-1"></i> Quay lại</a>
                        </div>
                    </div>

                    <div class="vs-card" style="max-width:720px;">
                        <div class="vs-card-body">
                            <div class="row g-4 align-items-center">
                                <div class="col-md-4 text-center">
                                    <img src="${env}/resources/images/avatar/${user.avatar}" alt="Avatar"
                                         class="rounded-circle border shadow-sm" style="width:140px;height:140px;object-fit:cover;"
                                         onerror="this.src='${env}/customer/img/logoVegetable-Shop.png'">
                                </div>
                                <div class="col-md-8">
                                    <h4 class="fw-bold mb-1">${user.fullName}</h4>
                                    <div class="text-muted mb-3">${user.email}</div>
                                    <div class="mb-2"><strong>Số điện thoại:</strong> ${user.phone}</div>
                                    <div class="mb-2"><strong>Địa chỉ:</strong> ${user.address}</div>
                                    <div class="mb-2">
                                        <strong>Vai trò:</strong>
                                        <span class="vs-badge ${user.role.name == 'ADMIN' ? 'vs-badge-danger' : 'vs-badge-info'} ms-1">${user.role.name}</span>
                                    </div>
                                    <div>
                                        <strong>Trạng thái:</strong>
                                        <c:choose>
                                            <c:when test="${user.status == null || user.status}">
                                                <span class="vs-badge vs-badge-success ms-1">Hoạt động</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="vs-badge vs-badge-danger ms-1">Đã khóa</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="/WEB-INF/views/administrator/layout/footer.jsp" />
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/administrator/layout/js.jsp" />
</body>
</html>
