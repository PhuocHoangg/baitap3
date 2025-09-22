<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8"%>
<html>
<head>
    <title>Danh sách cầu thủ</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <h2>Danh sách cầu thủ</h2>
    <a href="${pageContext.request.contextPath}/cauthu/add" class="btn btn-primary mb-3">Thêm cầu thủ</a>

    <c:if test="${not empty mess}">
        <div class="alert alert-success">${mess}</div>
    </c:if>

    <table class="table table-striped">
        <thead>
        <tr>
            <th>Mã</th>
            <th>Tên</th>
            <th>Ngày sinh</th>
            <th>Kinh nghiệm</th>
            <th>Vị trí</th>
            <th>Ảnh</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="c" items="${cauthuList}">
            <tr>
                <td>${c.id}</td>
                <td>${c.name}</td>
                <td>${c.birthday}</td>
                <td>${c.exprience}</td>
                <td>${c.location}</td>
                <td><img src="${pageContext.request.contextPath}${c.image}" alt="Ảnh" width="80"></td>
                <td>
                    <!-- link tới form edit -->
                    <a href="${pageContext.request.contextPath}/cauthu/edit/${c.id}" class="btn btn-sm btn-warning">
                        Sửa
                    </a>
                    <!-- link xóa -->
                    <a href="${pageContext.request.contextPath}/cauthu/delete/${c.id}"
                       class="btn btn-sm btn-danger"
                       onclick="return confirm('Bạn có chắc chắn muốn xóa?');">
                        Xóa
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
