<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digital Feedback Form</title>

    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Arial', sans-serif;
        }
        body {
            background: url('images/feedimg.jpg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.3);
            z-index: 1;
        }
        .form-container {
            position: relative;
            z-index: 2;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 500px;
        }
        h2 {
            text-align: center;
            color: #007bff;
            margin-bottom: 30px;
        }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 5px; }
        .form-control {
            width: 100%; padding: 10px; font-size: 16px;
            border-radius: 5px; border: 1px solid #ddd;
        }
        textarea.form-control { resize: vertical; }
        .btn-primary {
            background-color: #007bff; color: white; border: none;
            padding: 12px 20px; font-size: 16px; cursor: pointer;
            width: 100%; border-radius: 5px; transition: background-color 0.3s ease;
        }
        .btn-primary:hover { background-color: #0056b3; }
    </style>
</head>
<body>

<div class="overlay"></div>

<%
    // Variables for edit mode
    String id = request.getParameter("id");
    String name = "";
    String email = "";
    String feedback = "";
    boolean isEdit = false;

    if (id != null) {
        isEdit = true;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project", "root", "1234"
            );

            String sql = "SELECT * FROM feedback WHERE id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, id);

            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
                email = rs.getString("email");
                feedback = rs.getString("feedback");
            }

            conn.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>

<!-- Form container -->
<div class="form-container">
    <h2><%= isEdit ? "Edit Feedback" : "Digital Feedback Form" %></h2>

    <form action="<%= isEdit ? "update-feedback.jsp" : "feedbackprocessing.jsp" %>" method="post">

        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= id %>">
        <% } %>

        <div class="form-group">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" class="form-control"
                   value="<%= name %>" placeholder="Enter your full name" required>
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" class="form-control"
                   value="<%= email %>" placeholder="Enter your email" required>
        </div>

        <div class="form-group">
            <label for="feedback">Your Feedback</label>
            <textarea id="feedback" name="feedback" rows="5" class="form-control"
                      placeholder="Write your feedback here..." required><%= feedback %></textarea>
        </div>

        <div class="form-group">
            <input type="submit" value="<%= isEdit ? "Update Feedback" : "Submit Feedback" %>" class="btn-primary">
        </div>

    </form>
</div>

</body>
</html>
