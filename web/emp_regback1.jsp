<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Employee Registration</title>
</head>
<body>
<%
    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String gender = request.getParameter("gender");
    String dob = request.getParameter("dob");
    String createdAt = request.getParameter("createdAt");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/project", "root", "1234");

        String sql = "INSERT INTO empreg (first_name, last_name, email, password, phone_number, address, gender, date_of_birth, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, firstName);
        ps.setString(2, lastName);
        ps.setString(3, email);
        ps.setString(4, password);
        ps.setString(5, phone);
        ps.setString(6, address);
        ps.setString(7, gender);
        ps.setString(8, dob);
        ps.setString(9, createdAt);

        int result = ps.executeUpdate();

        if (result > 0) {
            out.println("<script>alert('Registration Successful!'); window.location='EmpLogin1.jsp';</script>");
        } else {
            out.println("<script>alert('Registration failed. Please try again.'); window.location='EmpReg1.jsp';</script>");
        }

        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
    }
%>
</body>
</html>
