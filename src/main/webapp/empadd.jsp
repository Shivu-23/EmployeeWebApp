<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>

<style>

body{
    margin:0;
    padding:0;
    min-height:100vh;
    background: linear-gradient(to right,#74ebd5,#ACB6E5);
    font-family: Arial, sans-serif;
}

.container{
    width:450px;
    margin:60px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 0 15px gray;
}

h2{
    text-align:center;
    color:#333;
    margin-bottom:25px;
}

label{
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:8px;
}

input[type=submit]{
    background:#3498db;
    color:white;
    border:none;
    cursor:pointer;
    font-size:16px;
}

input[type=submit]:hover{
    background:#2ecc71;
}

a{
    text-decoration:none;
    color:#3498db;
    font-weight:bold;
}

.home{
    text-align:center;
    margin-top:15px;
}

</style>

</head>
<body>

<div class="container">

<h2>Add Employee</h2>

<form action="AddEmployeeServlet" method="post">

<label>Emp No</label>
<input type="text" name="empno">

<label>Name</label>
<input type="text" name="empname">

<label>DOJ</label>
<input type="date" name="doj">

<label>Gender</label>
<input type="text" name="gender">

<label>Salary</label>
<input type="text" name="bsalary">

<input type="submit" value="Add Employee">

</form>

<div class="home">
<a href="index.jsp">Home</a>
</div>

</div>

</body>
</html>