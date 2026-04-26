<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Student, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<title>View Students | HMS</title>

<style>
body {
  margin: 0;
  font-family: Arial;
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

/* SEARCH BOX */
.search-box {
  width: 600px;
  margin: auto;
  background: rgba(255,255,255,0.08);
  padding: 20px;
  border-radius: 12px;
}

input {
  padding: 10px;
  border-radius: 8px;
  border: none;
  width: 70%;
}

.btn {
  padding: 10px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
}

.btn-search { background: #0f3460; color: white; }
.btn-all { background: gray; color: white; }

/* TABLE CARD */
.card {
  background: white;
  color: black;
  width: 90%;
  margin: 20px auto;
  padding: 20px;
  border-radius: 15px;
}

/* TABLE */
table {
  width: 100%;
  border-collapse: collapse;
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

tr:nth-child(even) {
  background: #f2f2f2;
}

/* BADGES */
.badge-room { background:#0f3460; color:white; padding:3px 8px; border-radius:6px; }
.badge-paid { background:green; color:white; padding:3px 8px; border-radius:6px; }
.badge-pending { background:red; color:white; padding:3px 8px; border-radius:6px; }

/* ACTION BUTTONS */
.action {
  padding: 5px 10px;
  border-radius: 10px;
  text-decoration: none;
  color: white;
}

.edit { background: orange; }
.delete { background: red; }

/* ALERT */
.alert {
  width: 600px;
  margin: 10px auto;
  padding: 10px;
  text-align: center;
  border-radius: 8px;
  background: #ffcccc;
  color: red;
}

/* FOOTER */
.footer {
  text-align: center;
  margin-top: 20px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
  <div>HMS</div>
  <div>
    <a href="index.jsp">Home</a>
    <a href="studentadd.jsp">Add Student</a>
  </div>
</div>

<div class="title">Student Records</div>

<%
String error = (String) request.getAttribute("error");
%>

<% if (error != null) { %>
  <div class="alert"><%= error %></div>
<% } %>

<!-- SEARCH -->
<div class="search-box">
<form action="DisplayStudentsServlet" method="get">

<input type="number" name="studentID" placeholder="Enter Student ID">
<button class="btn btn-search">Search</button>
<a href="DisplayStudentsServlet" class="btn btn-all">All</a>

</form>
</div>

<%
Student singleStudent = (Student) request.getAttribute("singleStudent");
List<Student> students = (List<Student>) request.getAttribute("students");
%>

<!-- SINGLE STUDENT -->
<% if (singleStudent != null) { %>

<div class="card">
<h3>Student Details</h3>

<table border="1">
<tr><th>ID</th><td><%= singleStudent.getStudentID() %></td></tr>
<tr><th>Name</th><td><%= singleStudent.getStudentName() %></td></tr>
<tr><th>Room</th><td><span class="badge-room"><%= singleStudent.getRoomNumber() %></span></td></tr>
<tr><th>Date</th><td><%= singleStudent.getAdmissionDate() %></td></tr>
<tr><th>Paid</th><td><span class="badge-paid">₹<%= singleStudent.getFeesPaid() %></span></td></tr>
<tr><th>Pending</th>
<td>
<span class="<%= singleStudent.getPendingFees()>0 ? "badge-pending" : "badge-paid" %>">
₹<%= singleStudent.getPendingFees() %>
</span>
</td>
</tr>
</table>

<br>

<a href="UpdateStudentServlet?studentID=<%= singleStudent.getStudentID() %>" class="action edit">Edit</a>
<a href="DeleteStudentServlet?studentID=<%= singleStudent.getStudentID() %>" class="action delete">Delete</a>

</div>

<!-- ALL STUDENTS -->
<% } else if (students != null) { %>

<div class="card">

<h3>All Students (<%= students.size() %>)</h3>

<% if (students.isEmpty()) { %>
<p>No students found</p>
<% } else { %>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Room</th>
<th>Date</th>
<th>Paid</th>
<th>Pending</th>
<th>Action</th>
</tr>

<% for (Student s : students) { %>
<tr>
<td>#<%= s.getStudentID() %></td>
<td><%= s.getStudentName() %></td>
<td><span class="badge-room"><%= s.getRoomNumber() %></span></td>
<td><%= s.getAdmissionDate() %></td>
<td><span class="badge-paid">₹<%= s.getFeesPaid() %></span></td>
<td>
<span class="<%= s.getPendingFees()>0 ? "badge-pending" : "badge-paid" %>">
₹<%= s.getPendingFees() %>
</span>
</td>
<td>
<a href="UpdateStudentServlet?studentID=<%= s.getStudentID() %>" class="action edit">Edit</a>
<a href="DeleteStudentServlet?studentID=<%= s.getStudentID() %>" class="action delete">Delete</a>
</td>
</tr>
<% } %>

</table>

<% } %>

</div>

<% } %>

<div class="footer">
<a href="index.jsp" style="color:white;">Back to Home</a>
</div>

</body>
</html>