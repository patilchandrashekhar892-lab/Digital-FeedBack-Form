<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<html>
    <head>
        <title>Admin Panel</title>

        <style>
            .header {
                background-color: #007bff;
                color: white;
                padding: 20px;
                text-align: center;
            }
            .sidebar {
                width: 150px;
                background-color: #333;
                height: 100vh;
                position: fixed;
                top: 0;
                left: 0;
                overflow: auto;
            }
            .sidebar a {
                display: block;
                color: white;
                padding: 16px;
                text-decoration: none;
            }
            .sidebar a:hover {
                background-color: #575757;
            }
            table {
                width: 70%;
                border-collapse: collapse;
                margin-right: 10px;
            }
            table, th, td {
                border: 1px solid black;
            }
            .th, td {
                padding: 8px;
                text-align: left;
            }
            th {
                background-color: #f2f2f2;
            }
            .right{
                margin-left: 250px;
                margin-right: 0;
            }
        </style>
    </head>
    <body>
        <div class="header">
            <h1>Admin Dashboard</h1>
        </div>
        <div class="sidebar">
            <a href="Admin.jsp">Home</a>
            <a href="users.jsp">Users</a>
            <a href="leave_request.jsp">Leave Requests</a>

        </div>
    <center><h1>Requests Of Employees</h1></center>
    <table border="1" class="right">
        <tr>
            <th>ID</th>
            <th>EmployeeID</th>
            <th>Email</th>
            <th>LeaveType</th>
            <th>StartDate</th>
            <th>EndDate</th>
            <th>Reason</th>
            <th>Status</th>
            <th>Approve</th>
            <th>Reject</th>

        </tr>
        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                // Load JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Connect to the database
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "1234");

                // Create a statement
                stmt = conn.createStatement();

                // Execute a query
                String sql = "SELECT * FROM leave_apply";
                rs = stmt.executeQuery(sql);

                // Process the result set
                while (rs.next()) {
                    int id = rs.getInt("id");
                    int employee_id = rs.getInt("employee_id");
                    String email = rs.getString("email");
                    String leave_type = rs.getString("leave_type");
                    String start_date = rs.getString("start_date");
                    String end_date = rs.getString("end_date");
                    String reason = rs.getString("reason");
                    String status = rs.getString("status");

        %>
        <tr>
            <td><%= id%></td>
            <td><%= employee_id%></td>
            <td><%= email%></td>
            <td><%= leave_type%></td>
            <td><%= start_date%></td>
            <td><%= end_date%></td>
            <td><%= reason%></td>
            <td><%= status%></td>


            <td>
                <form action="approve.jsp" method="post"  style="display:inline;">
                    <input type="hidden" name="id" value="<%=employee_id%>">
                    <button type="submit">Approve</button>
                </form>

            </td>
            <td>
                <form action="reject.jsp" method="post"  style="display:inline;">
                    <input type="hidden" name="id" value="<%=employee_id%>">
                    <button type="submit">Reject</button>
                </form>
            </td>

        </tr>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                // Close the resources
                if (rs != null) {
                    try {
                        rs.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
                if (stmt != null) {
                    try {
                        stmt.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
                if (conn != null) {
                    try {
                        conn.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            }
        %>
    </table>
</body>
</html>
