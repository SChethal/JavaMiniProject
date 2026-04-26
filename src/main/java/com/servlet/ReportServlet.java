package com.servlet;

import com.dao.HostelDAO;
import com.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

//@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String reportType = req.getParameter("reportType");
        HostelDAO dao = new HostelDAO();
        List<Student> results = null;
        String reportTitle = "";
        String error = null;

        try {
            if ("pending".equals(reportType)) {
                results = dao.getStudentsWithPendingFees();
                reportTitle = "Students with Pending Fees";

            } else if ("room".equals(reportType)) {
                String room = req.getParameter("roomNumber");
                if (room == null || room.trim().isEmpty()) {
                    error = "Please enter a room number.";
                } else {
                    results = dao.getStudentsByRoom(room.trim().toUpperCase());
                    reportTitle = "Students in Room: " + room.trim().toUpperCase();
                }

            } else if ("date".equals(reportType)) {
                String fromStr = req.getParameter("fromDate");
                String toStr   = req.getParameter("toDate");
                if (fromStr == null || toStr == null || fromStr.isEmpty() || toStr.isEmpty()) {
                    error = "Please provide both From and To dates.";
                } else {
                    Date from = Date.valueOf(fromStr);
                    Date to   = Date.valueOf(toStr);
                    if (from.after(to)) {
                        error = "From date cannot be after To date.";
                    } else {
                        results = dao.getStudentsByDateRange(from, to);
                        reportTitle = "Students Admitted from " + fromStr + " to " + toStr;
                    }
                }
            } else {
                error = "Invalid report type selected.";
            }
        } catch (IllegalArgumentException e) {
            error = "Invalid date format. Use YYYY-MM-DD.";
        }

        req.setAttribute("reportTitle", reportTitle);
        req.setAttribute("results", results);
        req.setAttribute("error", error);
        req.setAttribute("reportType", reportType);
        req.getRequestDispatcher("/report_result.jsp").forward(req, resp);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/report_form.jsp").forward(req, resp);
    }
}