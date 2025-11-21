<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Feedback</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            padding: 40px;
        }
        .container {
            max-width: 500px;
            margin: auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
        }
        h2 { text-align: center; color: #007bff; }
        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            color: white;
            background: #007bff;
            border: none;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn:hover { background: #0056b3; }
        p.success { color: green; text-align: center; font-weight: bold; }
        p.error { color: red; text-align: center; font-weight: bold; }
    </style>
</head>
<body>
<div class="container">
<%
    String id = request.getParameter("id");
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String feedback = request.getParameter("feedback");

    if (id != null && name != null && email != null && feedback != null) {
        String dbURL = "jdbc:mysql://localhost:3306/project";
        String dbUser = "root";
        String dbPassword = "1234";

        Connection conn = null;
        PreparedStatement pst = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

            String sql = "UPDATE feedback SET name=?, email=?, feedback=? WHERE id=?";
            pst = conn.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, feedback);
            pst.setInt(4, Integer.parseInt(id)); // Convert id to int

            int updated = pst.executeUpdate();

            if (updated > 0) {
%>
                <h2>Feedback Updated</h2>
                <p class="success">Your feedback has been successfully updated.</p>
<%
            } else {
%>
                <h2>Error</h2>
                <p class="error">Could not update feedback. Please try again.</p>
                <a href="feedbackprocessing.jsp"><button class="btn">Back</button></a>
<%
            }
        } catch (Exception e) {
%>
            <h2>Exception Occurred</h2>
            <p class="error"><%= e.getMessage() %></p>
            <a href="feedbackprocessing.jsp"><button class="btn">Back</button></a>
<%
        } finally {
            if (pst != null) try { pst.close(); } catch (SQLException e) {}
            if (conn != null) try { conn.close(); } catch (SQLException e) {}
        }
    } else {
%>
        <h2>Invalid Input</h2>
        <p class="error">All fields are required!</p>
        <a href="feedbackprocessing.jsp"><button class="btn">Back</button></a>
<%
    }
%>
</div>
</body>
</html>
