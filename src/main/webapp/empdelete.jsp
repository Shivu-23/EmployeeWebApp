<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Employee</title>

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
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 0 15px gray;
}

h2{
    text-align:center;
    margin-bottom:25px;
}

label{
    font-weight:bold;
}

input[type=text]{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid gray;
    border-radius:8px;
}

input[type=submit]{
    width:100%;
    padding:10px;
    background:#e74c3c;
    color:white;
    border:none;
    border-radius:8px;
    cursor:pointer;
    font-size:16px;
}

input[type=submit]:hover{
    background:#c0392b;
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

<h2>Delete Employee</h2>

<form action="DeleteEmployeeServlet" method="post">

<label>Emp No</label>
<input type="text" name="empno">

<input type="submit" value="Delete Employee">

</form>

<div class="home">
<a href="index.jsp">Home</a>
</div>

</div>

</body>
</html>