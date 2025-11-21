<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Processing</title>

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
        .message-container {
            position: relative;
            z-index: 2;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 500px;
            text-align: center;
        }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
        a.btn-primary {
            display: inline-block;
            background-color: #007bff; color: white; text-decoration: none;
            padding: 12px 20px; border-radius: 5px; margin-top: 20px;
        }
        a.btn-primary:hover { background-color: #0056b3; }
    </style>
</head>
<body>

<div class="overlay"></div>

<div class="message-container">
<%
    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String priceStr = request.getParameter("price");
    String qtyStr = request.getParameter("quantity");

    if(title != null && author != null && priceStr != null && qtyStr != null &&
       !title.isEmpty() && !author.isEmpty() && !priceStr.isEmpty() && !qtyStr.isEmpty()) {

        try {
            double price = Double.parseDouble(priceStr);
            int quantity = Integer.parseInt(qtyStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project", "root", "1234"
            );

            String sql = "INSERT INTO books (title, author, price, quantity) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, author);
            ps.setDouble(3, price);
            ps.setInt(4, quantity);

            int i = ps.executeUpdate();
            if(i > 0){
                out.println("<p class='success'>Book added successfully!</p>");
            } else {
                out.println("<p class='error'>Failed to add book.</p>");
            }

            ps.close();
            conn.close();

        } catch(NumberFormatException e){
            out.println("<p class='error'>Price and Quantity must be numeric.</p>");
        } catch(SQLException e){
            out.println("<p class='error'>Database error: " + e.getMessage() + "</p>");
        } catch(Exception e){
            out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
        }

    } else {
        out.println("<p class='error'>All fields are required.</p>");
    }
%>
    <a href="addBook.jsp" class="btn-primary">Back to Add Book</a>
</div>

</body>
</html>
