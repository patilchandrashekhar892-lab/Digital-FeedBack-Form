<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Feedback Submission</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .message { max-width: 600px; margin: auto; padding: 20px; border: 1px solid #ddd; border-radius: 8px; }
    </style>
</head>
<body>
<div class="message">
<%
    // Get form parameters
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String feedback = request.getParameter("feedback");

    // Database connection parameters
    String dbURL = "jdbc:mysql://localhost:3306/project"; // replace with your DB name
    String dbUser = "root";  // replace with your DB username
    String dbPassword = "1234"; // replace with your DB password

    Connection conn = null;
    PreparedStatement pst = null;

    try {
        // Load MySQL JDBC driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to database
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        // Insert feedback into table (ensure table exists)
        String sql = "INSERT INTO feedback (name, email, feedback) VALUES (?, ?, ?)";
        pst = conn.prepareStatement(sql);
        pst.setString(1, name);
        pst.setString(2, email);
        pst.setString(3, feedback);

        int row = pst.executeUpdate();

        if (row > 0) {
%>
            <h2>Thank You!</h2>
            <p>Your feedback has been submitted successfully.</p>
<%
        } else {
%>
            <h2>Oops!</h2>
            <p>There was a problem submitting your feedback. Please try again.</p>
<%
        }
    } catch(Exception e) {
%>
        <h2>Error:</h2>
        <p><%= e.getMessage() %></p>
<%
    } finally {
        try { if (pst != null) pst.close(); } catch(Exception e) {}
        try { if (conn != null) conn.close(); } catch(Exception e) {}
    }
%>
</div>
</body>
</html>
