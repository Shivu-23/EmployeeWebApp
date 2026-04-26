package com.servlet;

import java.io.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import com.dao.EmployeeDAO;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse res)
throws IOException {

res.setContentType("text/html");
PrintWriter out = res.getWriter();

try{

String empno   = req.getParameter("empno");
String empname = req.getParameter("empname");
String doj     = req.getParameter("doj");
String gender  = req.getParameter("gender");
String bsalary = req.getParameter("bsalary");

Connection con = EmployeeDAO.getConnection();

PreparedStatement ps = con.prepareStatement(
"insert into Employee values(?,?,?,?,?)");

ps.setInt(1, Integer.parseInt(empno));
ps.setString(2, empname);
ps.setString(3, doj);
ps.setString(4, gender);
ps.setDouble(5, Double.parseDouble(bsalary));

int i = ps.executeUpdate();

out.println("<html><head><style>");

out.println("body{margin:0;padding:0;background:linear-gradient(to right,#74ebd5,#ACB6E5);font-family:Arial;height:100vh;}");

out.println(".box{width:450px;margin:120px auto;background:white;padding:30px;border-radius:15px;text-align:center;box-shadow:0 0 15px gray;}");

out.println("a{text-decoration:none;color:#3498db;font-weight:bold;}");

out.println("</style></head><body>");

out.println("<div class='box'>");

if(i>0)
out.println("<h2>Employee Added Successfully</h2>");
else
out.println("<h2>Employee Not Added</h2>");

out.println("<br><a href='index.jsp'>Home</a>");

out.println("</div></body></html>");

}catch(Exception e){
out.println("<h2>"+e+"</h2>");
}

}
}