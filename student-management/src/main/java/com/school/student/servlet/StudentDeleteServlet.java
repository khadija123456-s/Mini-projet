package com.school.student.servlet;

import com.school.student.dao.StudentDAO;
import com.school.student.dao.StudentDAOImpl;
import com.school.student.util.DatabaseUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;

@WebServlet("/delete")
public class StudentDeleteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        try (Connection conn = DatabaseUtil.getConnection()) {
            StudentDAO dao = new StudentDAOImpl(conn);
            dao.delete(id);
            resp.sendRedirect("students");
        } catch (Exception e) {
            throw new ServletException("Error deleting student", e);
        }
    }
}
