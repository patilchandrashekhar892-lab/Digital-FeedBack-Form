<%@ page import="java.sql.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String course = request.getParameter("course");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/project", "root", "1234");

        String sql = "INSERT INTO studentdb VALUES (?, ?, ?, ?)";
        PreparedStatement pst = con.prepareStatement(sql);

        pst.setInt(1, id);
        pst.setString(2, name);
        pst.setString(3, email);
        pst.setString(4, course);

        pst.executeUpdate();
        con.close();

        response.sendRedirect("view-students.jsp");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
