<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Information Table</title>
    <style>
        body {
            display: flex;
            height: 100vh;
        }
        .sidebar {
            min-width: 200px;
            max-width: 200px;
            background: #343a40;
            color: #fff;
        }
        .sidebar a {
            color: #fff;
            text-decoration: none;
            padding: 10px;
            display: block;
        }
        .sidebar a:hover {
            background: #495057;
        }
        .main-content {
            flex-grow: 1;
            padding: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid black;
        }
        th, td {
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <a href="Admin.jsp">Home</a>
        <a href="Users.jsp"> Users</a>
        <a href="leave_request.jsp">Leave Requests</a>
      
    </div>
    <div class="main-content">
        <div class="container">
           
            <!-- Form to Add New Service -->
            <div class="mb-4">
                
            </div>

    <h2>User Information Table</h2>
    <table>
        <thead>
            <tr>
                <th>First Name</th>
                <th>Last Name</th>
                <th>Email</th>
                <th>Password</th>
                <th>Department</th>
                <th>Role</th>
              
            </tr>
        </thead>
        <tbody>
            <%
                String url = "jdbc:mysql://localhost:3306/project";
                String user = "root";
                String password = "1234";
                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    conn = DriverManager.getConnection(url, user, password);
                    stmt = conn.createStatement();
                    String sql = "SELECT * from use_reg";
                    rs = stmt.executeQuery(sql);
                    while (rs.next()) {
                        String firstName = rs.getString("firstName");
                        String lastName = rs.getString("LastName");
                    
                        String email = rs.getString("email");
                        String Password = rs.getString("password");
                        String department = rs.getString("department");
                        String role = rs.getString("role");
            %>
            <tr>
                <td><%= firstName %></td>
                <td><%= lastName %></td>
                
                <td><%= email %></td>
                <td><%= Password %></td>
                <td><%= department %></td>
                <td><%= role %></td>
            </tr>
            <%
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (stmt != null) try { stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            %>
        </tbody>
    </table>
</body>
</html>