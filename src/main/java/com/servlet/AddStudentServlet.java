package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

//@WebServlet("AddStudentServlet")
public class AddStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idStr        = req.getParameter("studentID").trim();
        String name         = req.getParameter("studentName").trim();
        String room         = req.getParameter("roomNumber").trim();
        String dateStr      = req.getParameter("admissionDate").trim();
        String paidStr      = req.getParameter("feesPaid").trim();
        String pendingStr   = req.getParameter("pendingFees").trim();

        // Server-side validation
        if (idStr.isEmpty() || name.isEmpty() || room.isEmpty() ||
            dateStr.isEmpty() || paidStr.isEmpty() || pendingStr.isEmpty()) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("/studentadd.jsp").forward(req, resp);
            return;
        }

        try {
            int id          = Integer.parseInt(idStr);
            double paid     = Double.parseDouble(paidStr);
            double pending  = Double.parseDouble(pendingStr);

            if (id <= 0 || paid < 0 || pending < 0) {
                req.setAttribute("error", "Invalid numeric values.");
                req.getRequestDispatcher("/studentadd.jsp").forward(req, resp);
                return;
            }

            HostelDAO dao = new HostelDAO();
            if (dao.studentExists(id)) {
                req.setAttribute("error", "Student ID " + id + " already exists!");
                req.getRequestDispatcher("/studentadd.jsp").forward(req, resp);
                return;
            }

            Student s = new Student(id, name, room, Date.valueOf(dateStr), paid, pending);
            boolean success = dao.addStudent(s);

            if (success) {
                req.setAttribute("success", "Student added successfully!");
            } else {
                req.setAttribute("error", "Failed to add student. Please try again.");
            }
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid number format. Please check your input.");
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", "Invalid date format. Use YYYY-MM-DD.");
        }

        req.getRequestDispatcher("/studentadd.jsp").forward(req, resp);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/studentadd.jsp").forward(req, resp);
    }
}