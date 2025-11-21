<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<html>
<head>
    <title>Leave Requests</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
            display: block; /* Changed from flex to block to align content at the top */
            min-height: 100vh; /* Ensures the body takes full height of the viewport */
        }

        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 20px;
        }

        .table-container {
            width: 80%;
            margin-top: 20px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            background-color: #fff;
            margin-left: auto;
            margin-right: auto; /* Centers the table container */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th, td {
            padding: 15px;
            border: 1px solid #ddd;
        }

        th {
            background-color: #4CAF50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #eaeaea;
        }

        .table-container td {
            font-size: 14px;
        }

        .table-container th {
            font-size: 16px;
        }

        .container {
            width: 100%;
            max-width: 1200px;
            margin: auto;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1> List of Leave Requests </h1>
        <div class="table-container">
            <table>
                <tr>
                    <th>ID</th>
                    <th>EmployeeID</th>
                    <th>Email</th>
                    <th>Leave Type</th>
                    <th>Start Date</th>
                    <th>End Date</th>
                    <th>Reason</th>
                    <th>Status</th>
                </tr>
                <%
                    // Declare database connection variables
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
                        String a = (String) session.getAttribute("email");

                        // SQL query to fetch leave requests for the logged-in user
                        String sql = "SELECT * FROM leave_apply WHERE email='" + a + "'";
                        rs = stmt.executeQuery(sql);

                        // Loop through the result set and display each leave request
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
                    <td><%= id %></td>
                    <td><%= employee_id %></td>
                    <td><%= email %></td>
                    <td><%= leave_type %></td>
                    <td><%= start_date %></td>
                    <td><%= end_date %></td>
                    <td><%= reason %></td>
                    <td><%= status %></td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        // Close the resources in the finally block to ensure they are always closed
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
        </div>
    </div>
</body>
</html>
