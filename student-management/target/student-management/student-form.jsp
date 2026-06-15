<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>${student == null ? 'Add' : 'Edit'} Student</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
        h1 { color: #333; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"] { width: 100%; max-width: 400px; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        input[type="submit"] { padding: 10px 20px; background: #007bff; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
        input[type="submit"]:hover { background: #0056b3; }
        .error { color: #dc3545; margin-bottom: 15px; }
    </style>
</head>
<body>
    <h1>${student == null ? 'Add' : 'Edit'} Student</h1>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}${student == null ? '/add' : '/edit'}" method="post">
        <c:if test="${student != null}">
            <input type="hidden" name="id" value="${student.id}">
        </c:if>
        <div class="form-group">
            <label for="name">Name</label>
            <input type="text" id="name" name="name" value="${student.name}" required>
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="${student.email}" required>
        </div>
        <input type="submit" value="${student == null ? 'Save' : 'Update'}">
    </form>
    <br>
    <a href="${pageContext.request.contextPath}/students" style="color: #007bff;">&larr; Back to list</a>
</body>
</html>
