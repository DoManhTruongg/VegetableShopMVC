<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout Success</title>
<script>
    alert("Bạn đã đăng xuất thành công!");
    window.location.href = "${pageContext.request.contextPath}/home"; 
</script>
</head>
<body>
</body>
</html>
