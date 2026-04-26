<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Student, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<title>Report Result | HMS</title>

<style>
body {
  margin: 0;
  font-family: Arial, sans-serif;
  background: linear-gradient(135deg,#1a1a2e,#16213e,#0f3460);
  color: white;
}

/* NAVBAR */
.navbar {
  display: flex;
  justify-content: space-between;
  padding: 15px 30px;
  background: rgba(255,255,255,0.1);
}

.navbar a {
  color: white;
  text-decoration: none;
  margin-left: 15px;
}

/* TITLE */
.title {
  text-align: center;
  font-size: 28px;
  margin: 30px 0;
}

/* CARD */
.card {
  background: white;
  color: black;
  width: 95%;
  margin: auto;
  padding: 20px;
  border-radius: 15px;
}

/* SUMMARY */
.summary {
  background: linear-gradient(135deg,#0f3460,#16213e);
  color: white;
  padding: 15px;
  border-radius: 10px;
  display: flex;
  justify-content: space-between;
}

/* TABLE */
table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 20px;
}

th {
  background: #0f3460;
  color: white;
  padding: 10px;
}

td {
  padding: 10px;
  text-align: center;
}

tr:hover {
  background: #f0f4ff;
}

/* BADGES */
.badge-room {
  background: #0f3460;
  color: white;
  padding: 4px 8px;
  border-radius: 6px;
}

.badge-paid {
  background: green;
  color: white;
  padding: 4px 8px;
  border-radius: 6px;
}

.badge-pending {
  background: red;
  color: white;
  padding: 4px 8px;
  border-radius: 6px;
}

/* FOOTER BUTTONS */
.actions {
  text-align: center;
  margin: 30px;
}

.actions a {
  text-decoration: none;
  color: white;
  border: 1px solid white;
  padding: 10px 25px;
  border-radius: 20px;
  margin: 10px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
  <div>HMS</div>
  <div>
    <a href="report_form.jsp">New Report</a>
    <a href="index.jsp">Home</a>
  </div>
</div>

<!-- TITLE -->
<div class="title">Report Results</div>

<%
String reportTitle = (String) request.getAttribute("reportTitle");
String error = (String) request.getAttribute("error");
List<Student> results = (List<Student>) request.getAttribute("results");
String rType = (String) request.getAttribute("reportType");
%>

<!-- ERROR -->
<% if (error != null) { %>
  <div style="text-align:center;color:red;"><%= error %></div>
<% } %>

<!-- RESULTS -->
<% if (results != null) { %>

<div class="card">

  <!-- SUMMARY -->
  <div class="summary">
    <div>
      <b><%= reportTitle %></b><br>
      <small><%= new java.util.Date() %></small>
    </div>
    <div><b><%= results.size() %> records</b></div>
  </div>

  <% if (results.isEmpty()) { %>
    <div style="text-align:center;margin:30px;">No records found</div>
  <% } else { %>

  <table>
    <tr>
      <th>ID</th>
      <th>Name</th>
      <th>Room</th>
      <th>Date</th>
      <th>Fees Paid</th>
      <th>Pending</th>
      <% if ("pending".equals(rType)) { %>
        <th>Status</th>
      <% } %>
    </tr>

    <%
    double totalPending = 0;
    for (Student s : results) {
      totalPending += s.getPendingFees();
    %>

    <tr>
      <td><%= s.getStudentID() %></td>
      <td><%= s.getStudentName() %></td>
      <td><span class="badge-room"><%= s.getRoomNumber() %></span></td>
      <td><%= s.getAdmissionDate() %></td>
      <td><span class="badge-paid">₹<%= s.getFeesPaid() %></span></td>
      <td>
        <span class="<%= s.getPendingFees() > 0 ? "badge-pending" : "badge-paid" %>">
          ₹<%= s.getPendingFees() %>
        </span>
      </td>

      <% if ("pending".equals(rType)) { %>
      <td>
        <% if (s.getPendingFees() > 10000) { %>
          High Due
        <% } else { %>
          Low Due
        <% } %>
      </td>
      <% } %>
    </tr>

    <% } %>

    <% if ("pending".equals(rType)) { %>
    <tr>
      <td colspan="5"><b>Total Pending</b></td>
      <td colspan="2"><b>₹<%= totalPending %></b></td>
    </tr>
    <% } %>

  </table>

  <% } %>

</div>

<% } %>

<!-- ACTIONS -->
<div class="actions">
  <a href="report_form.jsp">New Report</a>
  <a href="index.jsp">Home</a>
</div>

</body>
</html>