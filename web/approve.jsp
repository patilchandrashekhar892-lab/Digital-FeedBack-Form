<%-- 
    Document   : approveleave
    Created on : 20 Feb, 2025, 4:30 PM
    Author     : Nilesh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<%
    String employeeId = request.getParameter("id");

    if (employeeId != null) {
        try {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "1234");
           String approveLeaveQuery = "UPDATE leave_apply SET status = 'Approved' WHERE employee_id = ?";
           PreparedStatement pst = con.prepareStatement(approveLeaveQuery);
           pst.setInt(1, Integer.parseInt(employeeId));

           int rowsAffected = pst.executeUpdate();

           pst.close();
           con.close();

           if (rowsAffected > 0) {
               response.sendRedirect("leave_request.jsp?message=Leave approved successfully");
               System.out.println("Success: Approved");
           } else {
               System.out.println("Not Approved");
           }
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    } else {
        out.println("<p style='color:red;'>Invalid leave ID.</p>");
    }
%>
