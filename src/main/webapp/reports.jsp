<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reports</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#66e0c2,#a5b4fc);
}

.container{
    background:white;
    padding:40px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    width:500px;
    text-align:center;
}

h1{
    margin-bottom:30px;
    color:#1e3a5f;
}

input[type=text]{
    width:100%;
    padding:12px;
    margin-top:10px;
    margin-bottom:20px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:18px;
}

input[type=submit]{
    background:#3498db;
    color:white;
    border:none;
    padding:12px 30px;
    font-size:18px;
    border-radius:8px;
    cursor:pointer;
}

input[type=submit]:hover{
    background:#2980b9;
}
</style>

</head>
<body>

<div class="container">
<h1>Reports</h1>

<form action="ReportCriteriaServlet" method="post">

<label>Enter Letter:</label>
<input type="text" name="letter" required>

<input type="submit" value="Submit">

</form>

</div>

</body>
</html>