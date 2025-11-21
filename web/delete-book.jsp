<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");

    if(id != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project", "root", "1234"
            );

            String sql = "DELETE FROM books WHERE id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, id);

            int rowsDeleted = pst.executeUpdate();

            conn.close();

            if(rowsDeleted > 0) {
                response.sendRedirect("viewbook.jsp");
            } else {
                out.println("<p style='color:red;'>No book found with this ID.</p>");
            }
        } catch(Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    } else {
        out.println("<p style='color:red;'>Invalid book ID!</p>");
    }
%>
