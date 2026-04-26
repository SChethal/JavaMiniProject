<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.model.Student" %>
<!DOCTYPE html>
<html>
<head>
<title>Update Student | HMS</title>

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

/* SEARCH BOX */
.search-box {
  width: 520px;
  margin: 0 auto 20px;
  background: rgba(255,255,255,0.08);
  border: 1px solid rgba(255,255,255,0.2);
  border-radius: 12px;
  padding: 20px;
}

/* CARD */
.card {
  background: white;
  color: black;
  width: 520px;
  margin: 20px auto;
  padding: 25px;
  border-radius: 15px;
}

/* FORM */
label { font-weight: bold; }
input {
  width: 100%;
  padding: 10px;
  margin: 6px 0 12px;
  border-radius: 8px;
  border: 1px solid #ccc;
}

/* GRID */
.row { display: flex; gap: 10px; }
.col { flex: 1; }

/* BUTTONS */
.btn {
  padding: 12px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
  width: 100%;
}
.btn-search { background: #0f3460; color: white; }
.btn-update { background: #e6a817; color: white; }

/* ALERTS */
.alert {
  width: 520px;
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
  margin: 20px 0;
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

<div class="title">Update Student</div>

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
<form action="UpdateStudentServlet" method="get">
<label>Search by Student ID</label>
<input type="number" name="studentID" required>
<button class="btn btn-search">Load</button>
</form>
</div>

<!-- UPDATE FORM -->
<% if (student != null) { %>

<div class="card">
<h3 style="text-align:center;">Edit Student</h3>

<form action="UpdateStudentServlet" method="post" id="form">

<label>Student ID</label>
<input type="number" name="studentID" value="<%= student.getStudentID() %>" readonly>

<label>Student Name</label>
<input type="text" id="name" name="studentName" value="<%= student.getStudentName() %>" required>

<label>Room Number</label>
<input type="text" id="room" name="roomNumber" value="<%= student.getRoomNumber() %>" required>

<label>Admission Date</label>
<input type="date" id="date" name="admissionDate" value="<%= student.getAdmissionDate() %>" required>

<div class="row">
<div class="col">
<label>Fees Paid</label>
<input type="number" id="paid" name="feesPaid" value="<%= student.getFeesPaid() %>" required>
</div>

<div class="col">
<label>Pending Fees</label>
<input type="number" id="pending" name="pendingFees" value="<%= student.getPendingFees() %>" required>
</div>
</div>

<br>

<button class="btn btn-update">Update Student</button>

</form>
</div>

<% } %>

<div class="footer">
<a href="index.jsp" style="color:white;">Back to Home</a>
</div>

<script>
document.getElementById("form")?.addEventListener("submit", function(e){

let name = document.getElementById("name").value;
let room = document.getElementById("room").value;
let date = document.getElementById("date").value;
let paid = document.getElementById("paid").value;
let pending = document.getElementById("pending").value;

if(name.trim().length < 2){
  alert("Invalid Name"); e.preventDefault();
}

if(room.trim().length < 2){
  alert("Invalid Room"); e.preventDefault();
}

if(!date){
  alert("Select Date"); e.preventDefault();
}

if(paid < 0 || pending < 0){
  alert("Invalid Amount"); e.preventDefault();
}

});
</script>

</body>
</html>