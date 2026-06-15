<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Student List</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
        h1 { color: #333; }
        table { width: 100%; border-collapse: collapse; background: #fff; box-shadow: 0 1px 3px rgba(0,0,0,.1); }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #007bff; color: #fff; }
        tr:hover { background: #f1f1f1; }
        .actions a { margin: 0 5px; text-decoration: none; padding: 5px 10px; border-radius: 3px; font-size: 14px; }
        .edit { background: #ffc107; color: #333; }
        .delete { background: #dc3545; color: #fff; }
        .add { display: inline-block; margin-bottom: 15px; padding: 8px 16px; background: #28a745; color: #fff; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
    <h1>Students</h1>
    <a class="add" href="${pageContext.request.contextPath}/add">+ Add Student</a>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Actions</th>
        </tr>
        <c:forEach var="s" items="${students}">
            <tr>
                <td>${s.id}</td>
                <td>${s.name}</td>
                <td>${s.email}</td>
                <td class="actions">
                    <a class="edit" href="${pageContext.request.contextPath}/edit?id=${s.id}">Edit</a>
                    <a class="delete" href="${pageContext.request.contextPath}/delete?id=${s.id}" onclick="return confirm('Delete this student?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </table>
    <br>
    <a href="${pageContext.request.contextPath}/" style="color: #007bff;">&larr; Back</a>
</body>
</html>
