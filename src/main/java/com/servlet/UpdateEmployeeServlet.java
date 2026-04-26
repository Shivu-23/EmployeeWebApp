package com.servlet;

import java.io.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import com.dao.EmployeeDAO;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse res)
throws IOException {

res.setContentType("text/html");
PrintWriter out = res.getWriter();

try{

int empno = Integer.parseInt(req.getParameter("empno"));
double salary = Double.parseDouble(req.getParameter("salary"));

Connection con = EmployeeDAO.getConnection();

PreparedStatement ps =
con.prepareStatement("update Employee set Bsalary=? where Empno=?");

ps.setDouble(1, salary);
ps.setInt(2, empno);

int i = ps.executeUpdate();

out.println("<html>");
out.println("<head>");
out.println("<title>Update Employee</title>");

out.println("<style>");

out.println("body{");
out.println("margin:0;");
out.println("padding:0;");
out.println("height:100vh;");
out.println("display:flex;");
out.println("justify-content:center;");
out.println("align-items:center;");
out.println("background:linear-gradient(to right,#74ebd5,#ACB6E5);");
out.println("font-family:Arial;");
out.println("}");

out.println(".box{");
out.println("width:450px;");
out.println("background:white;");
out.println("padding:30px;");
out.println("border-radius:15px;");
out.println("text-align:center;");
out.println("box-shadow:0 0 15px gray;");
out.println("}");

out.println("a{");
out.println("text-decoration:none;");
out.println("color:#3498db;");
out.println("font-weight:bold;");
out.println("}");

out.println("</style>");

out.println("</head>");
out.println("<body>");

out.println("<div class='box'>");

if(i>0)
out.println("<h2>Employee Updated Successfully</h2>");
else
out.println("<h2>Employee Not Found</h2>");

out.println("<br><br>");
out.println("<a href='index.jsp'>Home</a>");

out.println("</div>");

out.println("</body>");
out.println("</html>");

}catch(Exception e){
out.println(e);
}

}
}