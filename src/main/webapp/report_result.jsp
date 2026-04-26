<%@ page import="java.sql.*" %>
<%@ page import="com.dao.EmployeeDAO" %>

<html>
<head>
<title>Report Result</title>

<style>

body{
margin:0;
padding:0;
font-family:Arial;
background:linear-gradient(to right,#74ebd5,#ACB6E5);
min-height:100vh;
}

.container{
width:90%;
margin:auto;
padding-top:40px;
text-align:center;
}

h1{
color:white;
margin-bottom:30px;
}

table{
width:80%;
margin:auto;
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
}

td{
padding:10px;
text-align:center;
}

tr:nth-child(even){
background:#f2f2f2;
}

.home{
display:inline-block;
margin-top:25px;
padding:12px 25px;
background:#27ae60;
color:white;
text-decoration:none;
border-radius:8px;
}

.msg{
font-size:25px;
color:white;
font-weight:bold;
margin-top:20px;
}

</style>
</head>

<body>

<div class="container">

<h1>Report Result</h1>

<%
String letter = request.getParameter("letter");

Connection con = EmployeeDAO.getConnection();

PreparedStatement ps =
con.prepareStatement("select * from Employee where Empno=?");

ps.setInt(1,Integer.parseInt(letter));

ResultSet rs = ps.executeQuery();

boolean found=false;
%>

<table border="1">

<tr>
<th>Emp No</th>
<th>Name</th>
<th>DOJ</th>
<th>Gender</th>
<th>Salary</th>
</tr>

<%
while(rs.next())
{
found=true;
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

<%
if(!found)
{
out.println("<div class='msg'>No Records Found</div>");
}
%>

<br>
<a href="index.jsp" class="home">Home</a>

</div>

</body>
</html>