<%@ page import="java.sql.*" %>
<%@ page import="com.dao.EmployeeDAO" %>

<html>
<body>

<h2>Report Result</h2>

<%
String letter = request.getParameter("letter");

Connection con = EmployeeDAO.getConnection();

PreparedStatement ps =
con.prepareStatement(
"select * from Employee where EmpName like ?");

ps.setString(1, letter + "%");

ResultSet rs = ps.executeQuery();

boolean found = false;

while(rs.next())
{
    found = true;
    out.println(rs.getInt(1) + " ");
    out.println(rs.getString(2) + "<br><br>");
}

if(!found)
{
    out.println("No Records Found");
}
%>

<br><br>
<a href="index.jsp">Home</a>

</body>
</html>