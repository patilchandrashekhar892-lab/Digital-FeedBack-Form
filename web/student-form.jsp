<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Form</title>
</head>
<body>

<%
    String id = request.getParameter("id");
    String name = "";
    String email = "";
    String course = "";
    boolean isEdit = false;

    if (id != null) {
        isEdit = true;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project", "root", "1234");

            String sql = "SELECT * FROM students WHERE id=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, id);

            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
                email = rs.getString("email");
                course = rs.getString("course");
            }
            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
%>

<h2><%= isEdit ? "Edit Student" : "Add Student" %></h2>

<form action="<%= isEdit ? "update-student.jsp" : "student-processing.jsp" %>" method="post">

    <% if (isEdit) { %>
        <input type="hidden" name="id" value="<%= id %>">
    <% } else { %>
        Student ID: <input type="number" name="id" required><br><br>
    <% } %>

    Name: <input type="text" name="name" value="<%= name %>" required><br><br>

    Email: <input type="email" name="email" value="<%= email %>" required><br><br>

    Course: <input type="text" name="course" value="<%= course %>" required><br><br>

    <input type="submit" value="<%= isEdit ? "Update Student" : "Add Student" %>">
</form>

</body>
</html>
