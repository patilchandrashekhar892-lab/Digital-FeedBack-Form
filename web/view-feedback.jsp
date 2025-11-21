<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Feedback</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f5;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #007bff;
        }
        table {
            width: 90%;
            margin: 25px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
            font-size: 16px;
        }
        th {
            background: #007bff;
            color: white;
        }
        tr:hover { background: #f1f1f1; }
        a.btn {
            padding: 6px 12px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }
        a.btn:hover {
            background: #0056b3;
        }
        a.delete-btn {
            background: red;
        }
        a.delete-btn:hover {
            background: darkred;
        }
    </style>
</head>
<body>

<h2>All Feedback Submissions</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Full Name</th>
        <th>Email</th>
        <th>Feedback</th>
        <th>Actions</th>
    </tr>

<%
    String dbURL = "jdbc:mysql://localhost:3306/project";
    String dbUser = "root";
    String dbPassword = "1234";

    Connection conn = null;
    Statement st = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
        st = conn.createStatement();

        rs = st.executeQuery("SELECT * FROM feedback ORDER BY id DESC");

        while (rs.next()) {
            int id = rs.getInt("id");
            String name = rs.getString("name");
            String email = rs.getString("email");
            String feedback = rs.getString("feedback");
%>

    <tr>
        <td><%= id %></td>
        <td><%= name %></td>
        <td><%= email %></td>
        <td><%= feedback %></td>
        <td>
            <a class="btn" href="feedbackform1.jsp?id=<%= id %>">Edit</a>
            <a class="btn delete-btn" href="delete-feedback.jsp?id=<%= id %>" 
               onclick="return confirm('Are you sure you want to delete this feedback?');">
               Delete
            </a>
        </td>
    </tr>

<%
        }
    } catch (Exception e) {
%>
<tr><td colspan="5" style="color:red; text-align:center;"><%= e.getMessage() %></td></tr>
<%
    }
%>

</table>

</body>
</html>
