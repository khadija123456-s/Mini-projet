<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, ma.enseignant.model.Student" %>
<html>
<head>
    <title>Student Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        a { text-decoration: none; color: #2196F3; margin-right: 10px; }
        .btn { display: inline-block; padding: 10px 20px; background-color: #4CAF50; color: white; text-decoration: none; border-radius: 4px; }
        .btn:hover { background-color: #45a049; }
        .delete { color: #f44336; }
    </style>
</head>
<body>
    <h1>Student Management</h1>
    <a href="add-student.jsp" class="btn">Add New Student</a>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Actions</th>
        </tr>
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            if (students != null) {
                for (Student s : students) {
        %>
            <tr>
                <td><%= s.getId() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getEmail() %></td>
                <td>
                    <a href="students?action=edit&id=<%= s.getId() %>">Edit</a>
                    <a href="students?action=delete&id=<%= s.getId() %>" class="delete" onclick="return confirm('Delete this student?')">Delete</a>
                </td>
            </tr>
        <%
                }
            }
        %>
    </table>
</body>
</html>
