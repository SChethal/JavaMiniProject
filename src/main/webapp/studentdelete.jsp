<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Student" %>
<!DOCTYPE html>
<html>
<head>
<title>Delete Student | HMS</title>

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
  width: 500px;
  margin: auto;
  background: rgba(255,255,255,0.08);
  padding: 20px;
  border-radius: 12px;
}

input {
  width: 100%;
  padding: 10px;
  border-radius: 8px;
  border: none;
  margin-top: 5px;
}

.btn {
  padding: 10px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
}

/* BUTTONS */
.btn-search {
  background: #0f3460;
  color: white;
  margin-top: 10px;
  width: 100%;
}

.btn-delete {
  background: red;
  color: white;
  width: 100%;
}

.btn-cancel {
  background: gray;
  color: white;
  text-align: center;
  display: block;
  padding: 10px;
  border-radius: 20px;
  text-decoration: none;
}

/* CARD */
.card {
  background: white;
  color: black;
  width: 500px;
  margin: 20px auto;
  padding: 25px;
  border-radius: 15px;
}

/* TABLE */
table {
  width: 100%;
  border-collapse: collapse;
}

td {
  padding: 8px;
}

tr:nth-child(even) {
  background: #f2f2f2;
}

/* ALERTS */
.alert {
  width: 500px;
  margin: 10px auto;
  padding: 10px;
  border-radius: 8px;
  text-align: center;
}

.error { background: #ffcccc; color: red; }
.success { background: #ccffcc; color: green; }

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
    <a href="DisplayStudentsServlet">View All</a>
  </div>
</div>

<div class="title">Delete Student</div>

<%
String error = (String) request.getAttribute("error");
String success = (String) request.getAttribute("success");
Student student = (Student) request.getAttribute("student");
%>

<% if (error != null) { %>
  <div class="alert error"><%= error %></div>
<% } %>

<% if (success != null) { %>
  <div class="alert success"><%= success %></div>
<% } %>

<!-- SEARCH -->
<div class="search-box">
<form action="DeleteStudentServlet" method="get">

<label>Search Student by ID</label>
<input type="number" name="studentID" required>

<button type="submit" class="btn btn-search">Find</button>

</form>
</div>

<!-- CONFIRM DELETE -->
<% if (student != null) { %>

<div class="card">

<h3 style="text-align:center;color:red;">Confirm Deletion</h3>
<p style="text-align:center;">This action cannot be undone</p>

<table>
<tr><td>ID</td><td><%= student.getStudentID() %></td></tr>
<tr><td>Name</td><td><%= student.getStudentName() %></td></tr>
<tr><td>Room</td><td><%= student.getRoomNumber() %></td></tr>
<tr><td>Date</td><td><%= student.getAdmissionDate() %></td></tr>
<tr><td>Fees Paid</td><td>₹<%= student.getFeesPaid() %></td></tr>
<tr><td>Pending</td><td>₹<%= student.getPendingFees() %></td></tr>
</table>

<br>

<form action="DeleteStudentServlet" method="post"
onsubmit="return confirm('Are you sure to delete?');">

<input type="hidden" name="studentID" value="<%= student.getStudentID() %>">

<button type="submit" class="btn btn-delete">Confirm Delete</button>

</form>

<br>

<a href="index.jsp" class="btn-cancel">Cancel</a>

</div>

<% } %>

<!-- FOOTER -->
<div class="footer">
  <a href="index.jsp" style="color:white;">Back to Home</a>
</div>

</body>
</html>