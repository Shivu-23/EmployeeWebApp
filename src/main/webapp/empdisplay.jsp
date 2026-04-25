<%@ page import="java.sql.*" %>
<%@ page import="com.dao.EmployeeDAO" %>

<html>
<body>

<h2>Employee Details</h2>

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

if(con == null)
{
    out.println("Database Connection Failed");
}
else
{
    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("select * from Employee");

    while(rs.next())
    {
%>

<tr>
<td><%= rs.getInt(1) %></td>
<td><%= rs.getString(2) %></td>
<td><%= rs.getString(3) %></td>
<td><%= rs.getString(4) %></td>
<td><%= rs.getDouble(5) %></td>
</tr>

<%
    }

    con.close();
}
%>

</table>

<br>
<a href="index.jsp">Home</a>

</body>
</html>