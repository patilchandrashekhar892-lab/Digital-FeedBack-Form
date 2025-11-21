<%-- 
    Document   : rejectleave
    Created on : 20 Feb, 2025, 4:30 PM
    Author     : Nilesh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<%
    // Retrieve leave ID from request
    String employeeId  = request.getParameter("id");

    if (employeeId != null) {
        try {
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "1234");
           String rejectLeaveQuery = "UPDATE leave_apply SET status = 'Rejected' WHERE employee_id = ?";
           PreparedStatement pst = con.prepareStatement(rejectLeaveQuery);
            pst.setInt(1, Integer.parseInt(employeeId));

            // Execute query
            int rowsAffected = pst.executeUpdate();

            // Close resources
            pst.close();
            con.close();

            if (rowsAffected > 0) {
                // Display success message
                out.println("<script>alert('Leave rejected successfully'); window.location.href='leave_request.jsp';</script>");
            } else {
                // Display failure message
                out.println("<script>alert('Leave not found'); window.location.href='leave_request.jsp';</script>");
            }
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    } else {
        out.println("<p style='color:red;'>Invalid leave ID.</p>");
    }
%>
