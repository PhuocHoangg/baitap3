<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Cập nhật cầu thủ</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card">
        <div class="card-header bg-warning text-dark text-center">
            <h2>Cập nhật Cầu Thủ</h2>
        </div>
        <div class="card-body">
            <form:form action="${pageContext.request.contextPath}/cauthu/edit" modelAttribute="cauThu" method="post">
                <form:hidden path="id"/>
                <div class="mb-3">
                    <label class="form-label">Họ tên</label>
                    <form:input path="name" cssClass="form-control"/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Ngày sinh</label>
                    <form:input path="birthday" type="date" cssClass="form-control"/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Kinh nghiệm</label>
                    <form:input path="exprience" cssClass="form-control"/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Vị trí</label>
                    <form:input path="location" cssClass="form-control"/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Ảnh (URL)</label>
                    <form:input path="image" cssClass="form-control"/>
                </div>
                <div class="d-flex justify-content-between">
                    <a href="${pageContext.request.contextPath}/cauthu/list" class="btn btn-secondary">Hủy</a>
                    <button type="submit" class="btn btn-success">Cập nhật</button>
                </div>
            </form:form>
        </div>
    </div>
</div>
</body>
</html>
