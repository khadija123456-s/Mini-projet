package com.school.student.servlet;

import com.school.student.dao.StudentDAO;
import com.school.student.dao.StudentDAOImpl;
import com.school.student.model.Student;
import com.school.student.util.DatabaseUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/students")
public class StudentListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try (Connection conn = DatabaseUtil.getConnection()) {
            StudentDAO dao = new StudentDAOImpl(conn);
            List<Student> students = dao.findAll();
            req.setAttribute("students", students);
            req.getRequestDispatcher("students.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException("Error listing students", e);
        }
    }
}
