<%@ page import="java.sql.*" %>
<%@ page import="com.dao.EmployeeDAO" %>

<html>
<head>
<title>Employee Details</title>

<style>

body{
margin:0;
padding:0;
font-family:Arial, sans-serif;
background:linear-gradient(to right,#74ebd5,#ACB6E5);
min-height:100vh;
}

.container{
width:90%;
margin:auto;
padding-top:40px;
}

h1{
text-align:center;
color:white;
margin-bottom:30px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0 0 15px gray;
border-radius:10px;
overflow:hidden;
}

th{
background:#2c3e50;
color:white;
padding:12px;
font-size:18px;
}

td{
padding:10px;
text-align:center;
font-size:17px;
}

tr:nth-child(even){
background:#f2f2f2;
}

tr:hover{
background:#dff9fb;
}

.home{
display:inline-block;
margin-top:25px;
padding:12px 25px;
background:#27ae60;
color:white;
text-decoration:none;
border-radius:8px;
font-size:18px;
}

.home:hover{
background:#219150;
}

</style>
</head>

<body>

<div class="container">

<h1>Employee Details</h1>

<table border="1">

<tr>
<th>Emp No</th>
<th>Name</th>
<th>DOJ</th>
<th>Gender</th>
<th>Salary</th>
</tr>

<%
Connection con = EmployeeDAO.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("select * from Employee");

while(rs.next())
{
%>

<tr>
<td><%=rs.getInt(1)%></td>
<td><%=rs.getString(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getString(4)%></td>
<td><%=rs.getDouble(5)%></td>
</tr>

<%
}
%>

</table>

<center>
<a href="index.jsp" class="home">Home</a>
</center>

</div>

</body>
</html>