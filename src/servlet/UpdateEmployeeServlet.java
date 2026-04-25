package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.EmployeeDAO;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = EmployeeDAO.getConnection();

            if (con == null) {
                out.println("<h2>Database Connection Failed</h2>");
                return;
            }

            int empno = Integer.parseInt(req.getParameter("empno"));
            double salary = Double.parseDouble(req.getParameter("bsalary"));

            ps = con.prepareStatement(
                    "UPDATE Employee SET Bsalary=? WHERE Empno=?");

            ps.setDouble(1, salary);
            ps.setInt(2, empno);

            int i = ps.executeUpdate();

            if (i > 0) {
                out.println("<h2>Employee Updated Successfully</h2>");
            } else {
                out.println("<h2>Employee Not Found</h2>");
            }

            out.println("<br><a href='index.jsp'>Home</a>");

        } catch (Exception e) {
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
        } finally {

            try {
                if (ps != null)
                    ps.close();
            } catch (Exception e) {
            }

            try {
                if (con != null)
                    con.close();
            } catch (Exception e) {
            }
        }
    }
}