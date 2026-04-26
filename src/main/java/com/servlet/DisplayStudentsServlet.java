package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

//@WebServlet("/DisplayStudentsServlet")
public class DisplayStudentsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idStr = req.getParameter("studentID");
        HostelDAO dao = new HostelDAO();

        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idStr.trim());
                Student s = dao.getStudentByID(id);
                if (s != null) {
                    req.setAttribute("singleStudent", s);
                } else {
                    req.setAttribute("error", "No student found with ID: " + id);
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "Invalid Student ID format.");
            }
        } else {
            List<Student> students = dao.getAllStudents();
            req.setAttribute("students", students);
        }

        req.getRequestDispatcher("/studentdisplay.jsp").forward(req, resp);
    }
}