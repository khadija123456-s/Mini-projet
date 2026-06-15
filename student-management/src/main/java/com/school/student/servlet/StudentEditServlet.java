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

@WebServlet("/edit")
public class StudentEditServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        try (Connection conn = DatabaseUtil.getConnection()) {
            StudentDAO dao = new StudentDAOImpl(conn);
            Student student = dao.findById(id);
            if (student == null) {
                resp.sendRedirect("students");
                return;
            }
            req.setAttribute("student", student);
            req.getRequestDispatcher("student-form.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException("Error loading student", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String email = req.getParameter("email");

        if (name == null || email == null || name.trim().isEmpty() || email.trim().isEmpty()) {
            req.setAttribute("error", "Name and email are required");
            req.getRequestDispatcher("student-form.jsp").forward(req, resp);
            return;
        }

        try (Connection conn = DatabaseUtil.getConnection()) {
            StudentDAO dao = new StudentDAOImpl(conn);
            dao.update(new Student(id, name.trim(), email.trim()));
            resp.sendRedirect("students");
        } catch (Exception e) {
            throw new ServletException("Error updating student", e);
        }
    }
}
