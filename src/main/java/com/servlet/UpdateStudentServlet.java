package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;

import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

//@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {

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
                req.setAttribute("error", "Invalid Student ID format.");
            }
        }
        req.getRequestDispatcher("/studentupdate.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idStr      = req.getParameter("studentID").trim();
        String name       = req.getParameter("studentName").trim();
        String room       = req.getParameter("roomNumber").trim();
        String dateStr    = req.getParameter("admissionDate").trim();
        String paidStr    = req.getParameter("feesPaid").trim();
        String pendingStr = req.getParameter("pendingFees").trim();

        if (idStr.isEmpty() || name.isEmpty() || room.isEmpty() ||
            dateStr.isEmpty() || paidStr.isEmpty() || pendingStr.isEmpty()) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("/studentupdate.jsp").forward(req, resp);
            return;
        }

        try {
            int id         = Integer.parseInt(idStr);
            double paid    = Double.parseDouble(paidStr);
            double pending = Double.parseDouble(pendingStr);

            if (paid < 0 || pending < 0) {
                req.setAttribute("error", "Fee values cannot be negative.");
                req.getRequestDispatcher("/studentupdate.jsp").forward(req, resp);
                return;
            }

            HostelDAO dao = new HostelDAO();
            Student s = new Student(id, name, room, Date.valueOf(dateStr), paid, pending);
            boolean success = dao.updateStudent(s);

            if (success) {
                req.setAttribute("success", "Student updated successfully!");
                req.setAttribute("student", s);
            } else {
                req.setAttribute("error", "Update failed. Student ID may not exist.");
            }
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid number format.");
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", "Invalid date format. Use YYYY-MM-DD.");
        }

        req.getRequestDispatcher("/studentupdate.jsp").forward(req, resp);
    }
}