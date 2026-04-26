<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Hostel Management System</title>

<style>
body {
  margin: 0;
  font-family: Arial, sans-serif;
  background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
  color: white;
}

/* NAVBAR */
.navbar {
  display: flex;
  justify-content: space-between;
  padding: 15px 30px;
  background: rgba(255,255,255,0.1);
}

.navbar h2 {
  margin: 0;
}

/* HERO */
.hero {
  text-align: center;
  padding: 60px 20px;
}

.hero h1 {
  font-size: 40px;
  margin-bottom: 10px;
}

/* CARD GRID */
.container {
  width: 90%;
  margin: auto;
}

.row {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
}

.card {
  background: rgba(255,255,255,0.1);
  border-radius: 15px;
  padding: 20px;
  margin: 15px;
  width: 250px;
  text-align: center;
  transition: 0.3s;
}

.card:hover {
  background: rgba(255,255,255,0.2);
  transform: translateY(-5px);
}

.card h3 {
  margin: 10px 0;
}

.card p {
  font-size: 14px;
}

/* BUTTONS */
.btn {
  display: inline-block;
  margin-top: 10px;
  padding: 8px 15px;
  border-radius: 20px;
  text-decoration: none;
  color: white;
  font-size: 14px;
}

.green { background: #28a745; }
.yellow { background: #ffc107; color: black; }
.red { background: #dc3545; }
.blue { background: #007bff; }
.cyan { background: #17a2b8; }

/* STATS BAR */
.stats {
  margin-top: 40px;
  padding: 20px;
  text-align: center;
  background: rgba(255,255,255,0.1);
  border-radius: 10px;
}

/* FOOTER */
footer {
  text-align: center;
  margin-top: 20px;
  padding: 15px;
  font-size: 12px;
  color: #ccc;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
  <h2>Hostel Management System</h2>
  <div>AIET Hostel Admin Portal</div>
</div>

<!-- HERO -->
<div class="hero">
  <h1>Welcome to ALVA'S</h1>
  <p>Efficiently manage student admissions, room allocations, and fee records</p>
</div>

<!-- CARDS -->
<div class="container">
  <div class="row">

    <div class="card">
      <h3>Add Student</h3>
      <p>Register a new student</p>
      <a href="studentadd.jsp" class="btn green">Add</a>
    </div>

    <div class="card">
      <h3>Update Student</h3>
      <p>Modify student details</p>
      <a href="studentupdate.jsp" class="btn yellow">Update</a>
    </div>

    <div class="card">
      <h3>Delete Student</h3>
      <p>Remove student record</p>
      <a href="studentdelete.jsp" class="btn red">Delete</a>
    </div>

    <div class="card">
      <h3>View Students</h3>
      <p>Display all students</p>
      <a href="DisplayStudentsServlet" class="btn cyan">View</a>
    </div>

    <div class="card">
      <h3>Reports</h3>
      <p>Generate reports</p>
      <a href="report_form.jsp" class="btn blue">Reports</a>
    </div>

  </div>

  <!-- STATS -->
  <div class="stats">
    MVC Architecture | Prepared Statements | Input Validation | MySQL + JDBC
  </div>
</div>

<!-- FOOTER -->
<footer>
© 2025 Hostel Management System | Alva's Institute of Engineering & Technology
</footer>

</body>
</html>