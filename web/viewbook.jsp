<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Books</title>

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
            align-items: flex-start;
            padding-top: 50px;
        }
        .overlay {
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(0,0,0,0.3);
            z-index: 1;
        }
        .table-container {
            position: relative;
            z-index: 2;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            width: 90%;
            max-width: 900px;
        }
        h2 {
            text-align: center;
            color: #007bff;
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 16px;
        }
        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) { background-color: #f9f9f9; }
        a {
            text-decoration: none;
            color: #007bff;
        }
        a:hover { color: #0056b3; }
        .btn-add {
            display: inline-block;
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-decoration: none;
        }
        .btn-add:hover { background-color: #0056b3; }
    </style>
</head>
<body>

<div class="overlay"></div>

<div class="table-container">
    <h2>Books List</h2>

    <a href="addBook.jsp" class="btn-add">Add New Book</a>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Actions</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/project", "root", "1234"
                );

                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM books");

                while(rs.next()) {
                    String bid = rs.getString("id");
                    String btitle = rs.getString("title");
                    String bauthor = rs.getString("author");
                    String bprice = rs.getString("price");
                    String bqty = rs.getString("quantity");
        %>
        <tr>
            <td><%= bid %></td>
            <td><%= btitle %></td>
            <td><%= bauthor %></td>
            <td><%= bprice %></td>
            <td><%= bqty %></td>
            <td>
                <a href="addBook.jsp?id=<%= bid %>">Edit</a> |
                <a href="delete-book.jsp?id=<%= bid %>" 
                   onclick="return confirm('Are you sure you want to delete this book?');">Delete</a>
            </td>
        </tr>
        <%
                }
                conn.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</div>

</body>
</html>
