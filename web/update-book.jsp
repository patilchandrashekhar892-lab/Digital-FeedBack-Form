<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Book</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 50px;
        }
        .message {
            display: inline-block;
            padding: 20px;
            border-radius: 10px;
            background-color: #f0f8ff;
            color: #007bff;
            font-size: 18px;
        }
        a {
            display: block;
            margin-top: 20px;
            color: #007bff;
            text-decoration: none;
        }
        a:hover { color: #0056b3; }
    </style>
</head>
<body>

<%
    String id = request.getParameter("id");
    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String price = request.getParameter("price");
    String quantity = request.getParameter("quantity");

    if(id != null && title != null && author != null && price != null && quantity != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project", "root", "1234"
            );

            String sql = "UPDATE books SET title=?, author=?, price=?, quantity=? WHERE id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, title);
            pst.setString(2, author);
            pst.setString(3, price);
            pst.setString(4, quantity);
            pst.setString(5, id);

            int rowsUpdated = pst.executeUpdate();
            if(rowsUpdated > 0) {
%>
                <div class="message">Book updated successfully!</div>
<%
            } else {
%>
                <div class="message" style="color:red;">No book found with this ID.</div>
<%
            }

            conn.close();
        } catch(Exception e) {
%>
            <div class="message" style="color:red;">Error: <%= e.getMessage() %></div>
<%
        }
    } else {
%>
    <div class="message" style="color:red;">Invalid input data!</div>
<%
    }
%>

<a href="viewbook.jsp">Back to Book List</a>

</body>
</html>
