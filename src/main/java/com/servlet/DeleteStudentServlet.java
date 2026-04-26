package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;
import javax.servlet.annotation.WebServlet;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

//@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("studentID");
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idStr.trim());
                HostelDAO dao = new HostelDAO();
                Student s = dao.getStudentByID(id);
                if (s != null) {
                    req.setAttribute("student", s);
                } else {
                    req.setAttribute("error", "No student found with ID: " + id);
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "Invalid Student ID.");
            }
        }
        req.getRequestDispatcher("/studentdelete.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("studentID");

        if (idStr == null || idStr.trim().isEmpty()) {
            req.setAttribute("error", "Student ID is required.");
            req.getRequestDispatcher("/studentdelete.jsp").forward(req, resp);
            return;
        }

        try {
            int id = Integer.parseInt(idStr.trim());
            HostelDAO dao = new HostelDAO();

            if (!dao.studentExists(id)) {
                req.setAttribute("error", "Student ID " + id + " does not exist.");
                req.getRequestDispatcher("/studentdelete.jsp").forward(req, resp);
                return;
            }

            boolean success = dao.deleteStudent(id);
            if (success) {
                req.setAttribute("success", "Student ID " + id + " deleted successfully!");
            } else {
                req.setAttribute("error", "Deletion failed. Please try again.");
            }
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid Student ID format.");
        }

        req.getRequestDispatcher("/studentdelete.jsp").forward(req, resp);
    }
}