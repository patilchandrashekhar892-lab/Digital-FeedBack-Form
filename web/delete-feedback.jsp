<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");

    String dbURL = "jdbc:mysql://localhost:3306/project";
    String dbUser = "root";
    String dbPassword = "1234";

    Connection conn = null;
    PreparedStatement pst = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        String sql = "DELETE FROM feedback WHERE id=?";
        pst = conn.prepareStatement(sql);
        pst.setString(1, id);

        pst.executeUpdate();

        response.sendRedirect("view-feedback.jsp");  // Return to list

    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    }
%>
