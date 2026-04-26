<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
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
}

h1{
    text-align:center;
    color:#1e3a5f;
    margin-bottom:30px;
}

label{
    font-size:22px;
    display:block;
    margin-top:15px;
    margin-bottom:8px;
}

input[type=text]{
    width:100%;
    padding:12px;
    font-size:18px;
    border:1px solid #ccc;
    border-radius:8px;
}

input[type=submit]{
    width:100%;
    margin-top:25px;
    padding:14px;
    font-size:20px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:10px;
    cursor:pointer;
}

input[type=submit]:hover{
    background:#2980b9;
}
</style>

</head>
<body>

<div class="container">

<h1>Update Employee</h1>

<form action="UpdateEmployeeServlet" method="post">

<label>Emp No:</label>
<input type="text" name="empno" required>

<label>New Salary:</label>
<input type="text" name="salary" required>

<input type="submit" value="Update">

</form>

</div>

</body>
</html>