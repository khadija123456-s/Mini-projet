<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Student Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
        h1 { color: #333; }
        a { display: inline-block; padding: 10px 20px; background: #007bff; color: #fff; text-decoration: none; border-radius: 4px; }
        a:hover { background: #0056b3; }
    </style>
</head>
<body>
    <h1>Student Management Application</h1>
    <p>Welcome to the student management system.</p>
    <a href="${pageContext.request.contextPath}/students">View Students</a>
</body>
</html>
