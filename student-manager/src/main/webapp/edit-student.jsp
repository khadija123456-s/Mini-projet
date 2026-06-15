<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="ma.enseignant.model.Student" %>
<html>
<head>
    <title>Edit Student</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        form { width: 400px; margin-top: 20px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"] { width: 100%; padding: 8px; margin-bottom: 15px; border: 1px solid #ddd; border-radius: 4px; }
        input[type="submit"] { padding: 10px 20px; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer; }
        input[type="submit"]:hover { background-color: #45a049; }
        a { color: #2196F3; text-decoration: none; }
    </style>
</head>
<body>
    <h1>Edit Student</h1>
    <form action="students?action=update" method="post">
        <%
            Student student = (Student) request.getAttribute("student");
        %>
        <input type="hidden" name="id" value="<%= student.getId() %>">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" value="<%= student.getName() %>" required>
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" value="<%= student.getEmail() %>" required>
        <input type="submit" value="Update">
    </form>
    <br>
    <a href="students">Back to list</a>
</body>
</html>
