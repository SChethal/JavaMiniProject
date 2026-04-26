<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Reports | HMS</title>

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
  font-size: 30px;
  margin: 40px 0;
}

/* CARD GRID */
.row {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
}

.card {
  background: rgba(255,255,255,0.9);
  color: black;
  padding: 20px;
  margin: 15px;
  width: 220px;
  border-radius: 15px;
  text-align: center;
  cursor: pointer;
  transition: 0.3s;
}

.card:hover {
  transform: translateY(-5px);
}

.selected {
  border: 3px solid #0f3460;
}

/* EXTRA FIELDS */
.box {
  width: 400px;
  margin: 20px auto;
  background: white;
  color: black;
  padding: 20px;
  border-radius: 10px;
  display: none;
}

input {
  width: 100%;
  padding: 8px;
  margin: 8px 0;
}

/* BUTTON */
button {
  width: 300px;
  margin: 20px auto;
  display: block;
  padding: 12px;
  background: linear-gradient(135deg,#0f3460,#e94560);
  color: white;
  border: none;
  border-radius: 20px;
}

/* BACK */
.back {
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
<div class="title">Generate Reports</div>

<form action="ReportServlet" method="post">

<input type="hidden" name="reportType" id="reportType">

<!-- CARDS -->
<div class="row">

  <div class="card" onclick="selectType('pending', this)">
    <h3>Pending Fees</h3>
    <p>Students with pending fees</p>
  </div>

  <div class="card" onclick="selectType('room', this)">
    <h3>By Room</h3>
    <p>Students by room</p>
  </div>

  <div class="card" onclick="selectType('date', this)">
    <h3>Date Range</h3>
    <p>Students by date</p>
  </div>

</div>

<!-- EXTRA INPUT -->
<div class="box" id="extraBox">

  <div id="roomField">
    Room Number:
    <input type="text" name="roomNumber">
  </div>

  <div id="dateField">
    From Date:
    <input type="date" name="fromDate">
    To Date:
    <input type="date" name="toDate">
  </div>

</div>

<button type="submit" id="btn" style="display:none;">Generate Report</button>

</form>

<div class="back">
  <a href="index.jsp" style="color:white;">← Back to Home</a>
</div>

<script>
function selectType(type, el) {
  document.querySelectorAll('.card').forEach(c => c.classList.remove('selected'));
  el.classList.add('selected');

  document.getElementById("reportType").value = type;

  document.getElementById("extraBox").style.display = "none";
  document.getElementById("roomField").style.display = "none";
  document.getElementById("dateField").style.display = "none";

  if(type === "room"){
    document.getElementById("extraBox").style.display = "block";
    document.getElementById("roomField").style.display = "block";
  }
  else if(type === "date"){
    document.getElementById("extraBox").style.display = "block";
    document.getElementById("dateField").style.display = "block";
  }

  document.getElementById("btn").style.display = "block";
}
</script>

</body>
</html>