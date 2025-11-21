<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="javax.servlet.http.*" %>

<%
// Get login data
String email = request.getParameter("email");
String password = request.getParameter("password");
session.setAttribute("email", email);
// Database connection details
String jdbcURL = "jdbc:mysql://localhost:3306/project";
String dbUser = "root";
String dbPassword = "1234";

String sql = "SELECT * FROM use_reg WHERE Email = ? AND Password = ?";

Connection conn = null;
PreparedStatement statement = null;
ResultSet resultSet = null;

try {
    // Load the JDBC driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Connect to the database
    conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

    // Prepare and bind the statement
    statement = conn.prepareStatement(sql);
    statement.setString(1, email);
    statement.setString(2, password);

    // Execute the query
    resultSet = statement.executeQuery();

    if (resultSet.next()) {
        // Create a session and set attributes
//        HttpSession session = request.getSession();
        session.setAttribute("email", email);
        session.setAttribute("password", password);

        response.sendRedirect("userhome.jsp"); // Redirecting before writing response
    } else {
        out.println("Invalid email or password. Please try again.");
    }
} catch (SQLException e) {
    out.println("Login failed! Please try again.");
    e.printStackTrace();
} catch (ClassNotFoundException e) {
    out.println("JDBC Driver not found! Please try again.");
    e.printStackTrace();
} finally {
    // Close resources
    try {
        if (resultSet != null) resultSet.close();
        if (statement != null) statement.close();
        if (conn != null) conn.close();
    } catch (SQLException ex) {
        ex.printStackTrace();
    }
}
%>
