<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Add Student | HMS</title>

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

/* FORM CARD */
.card {
  background: white;
  color: black;
  width: 500px;
  margin: auto;
  padding: 30px;
  border-radius: 15px;
}

/* INPUTS */
input {
  width: 100%;
  padding: 10px;
  margin-top: 5px;
  margin-bottom: 15px;
  border-radius: 8px;
  border: 1px solid #ccc;
}

label {
  font-weight: bold;
}

/* BUTTONS */
.btn {
  padding: 12px;
  border: none;
  border-radius: 20px;
  cursor: pointer;
  width: 100%;
}

.btn-submit {
  background: #0f3460;
  color: white;
}

.btn-reset {
  background: gray;
  color: white;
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

<!-- TITLE -->
<div class="title">Add New Student</div>

<%
String error = (String) request.getAttribute("error");
String success = (String) request.getAttribute("success");
%>

<% if (error != null) { %>
  <div class="alert error"><%= error %></div>
<% } %>

<% if (success != null) { %>
  <div class="alert success"><%= success %></div>
<% } %>

<!-- FORM -->
<div class="card">

<form action="AddStudentServlet" method="post" id="form">

<label>Student ID</label>
<input type="number" name="studentID" id="id" required>

<label>Student Name</label>
<input type="text" name="studentName" id="name" required>

<label>Room Number</label>
<input type="text" name="roomNumber" id="room" required>

<label>Admission Date</label>
<input type="date" name="admissionDate" id="date" required>

<label>Fees Paid</label>
<input type="number" name="feesPaid" id="paid" required>

<label>Pending Fees</label>
<input type="number" name="pendingFees" id="pending" required>

<button type="submit" class="btn btn-submit">Add Student</button>
<br><br>
<button type="reset" class="btn btn-reset">Reset</button>

</form>

</div>

<!-- FOOTER -->
<div class="footer">
  <a href="index.jsp" style="color:white;">Back to Home</a>
</div>

<script>
document.getElementById("form").addEventListener("submit", function(e){

let id = document.getElementById("id").value;
let name = document.getElementById("name").value;
let room = document.getElementById("room").value;
let date = document.getElementById("date").value;
let paid = document.getElementById("paid").value;
let pending = document.getElementById("pending").value;

if(id <= 0){
  alert("Invalid ID");
  e.preventDefault();
}

if(name.trim().length < 2){
  alert("Invalid Name");
  e.preventDefault();
}

if(room.trim().length < 2){
  alert("Invalid Room");
  e.preventDefault();
}

if(!date){
  alert("Select Date");
  e.preventDefault();
}

if(paid < 0 || pending < 0){
  alert("Invalid Amount");
  e.preventDefault();
}

});
</script>

</body>
</html>