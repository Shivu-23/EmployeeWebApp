package com.servlet;

import java.io.*;
import javax.servlet.http.*;

public class ReportCriteriaServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse res)
throws IOException {

String letter=req.getParameter("letter");

res.sendRedirect("report_result.jsp?letter="+letter);
}
}