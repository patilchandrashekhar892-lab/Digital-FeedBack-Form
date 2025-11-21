<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Book</title>

    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Arial', sans-serif;
        }
        body {
            background: url('images/booksbg.jpg') no-repeat center center fixed;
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
    String title = "";
    String author = "";
    String price = "";
    String quantity = "";
    boolean isEdit = false;

    if (id != null) {
        isEdit = true;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project", "root", "1234"
            );

            String sql = "SELECT * FROM books WHERE id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, id);

            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                title = rs.getString("title");
                author = rs.getString("author");
                price = rs.getString("price");
                quantity = rs.getString("quantity");
            }

            conn.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    }
%>

<div class="form-container">
    <h2><%= isEdit ? "Edit Book" : "Add New Book" %></h2>

    <form action="<%= isEdit ? "update-book.jsp" : "bookprocessing.jsp" %>" method="post">

        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%= id %>">
        <% } %>

        <div class="form-group">
            <label for="title">Book Title</label>
            <input type="text" id="title" name="title" class="form-control"
                   value="<%= title %>" placeholder="Enter book title" required>
        </div>

        <div class="form-group">
            <label for="author">Author Name</label>
            <input type="text" id="author" name="author" class="form-control"
                   value="<%= author %>" placeholder="Enter author's name" required>
        </div>

        <div class="form-group">
            <label for="price">Price</label>
            <input type="number" step="0.01" id="price" name="price" class="form-control"
                   value="<%= price %>" placeholder="Enter price" required>
        </div>

        <div class="form-group">
            <label for="quantity">Quantity</label>
            <input type="number" id="quantity" name="quantity" class="form-control"
                   value="<%= quantity %>" placeholder="Enter quantity" required>
        </div>

        <div class="form-group">
            <input type="submit" value="<%= isEdit ? "Update Book" : "Add Book" %>" class="btn-primary">
        </div>

    </form>
</div>

</body>
</html>
