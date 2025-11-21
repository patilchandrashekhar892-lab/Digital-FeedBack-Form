<%-- 
    Document   : use_regback
    Created on : 5 Feb, 2025, 1:50:08 PM
    Author     : Avdhut
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
      
       <%
            String firstname,lastname,email,password,confirm_pass,department,role;
            firstname=request.getParameter("firstName");
            lastname=request.getParameter("lastName");
            email=request.getParameter("email");
            
            password=request.getParameter("password");
            confirm_pass=request.getParameter("confirmPassword");
            department=request.getParameter("department");
            role=request.getParameter("role");
            
            try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url="jdbc:mysql://localhost:3306/project";
            String user="root";
            String pass1="1234";
            Connection con=DriverManager.getConnection(url,user,pass1);
            String sql1="select * from use_reg where firstname=?";
            PreparedStatement ps1=con.prepareStatement(sql1);
            ps1.setString(1,firstname);
            ResultSet rs1=ps1.executeQuery();
            if(rs1.next())
            {
             out.println("user already exist");
            }
            else
            {
            String sql="insert into use_reg(firstname,lastname,email,password,confirm_pass,department,role)values(?,?,?,?,?,?,?)";
            PreparedStatement ps=con.prepareStatement(sql);
            ps.setString(1,firstname);
            ps.setString(2,lastname);
            ps.setString(3,email);
            
            ps.setString(4,password);
            ps.setString(5,confirm_pass);
            ps.setString(6,department);
            ps.setString(7,role);
            
            int cnt=ps.executeUpdate();
            if(cnt>0)
            // out.print("Thanks for registration");
                response.sendRedirect("Login.jsp");
            else
             out.print("Registration Fail ");
             con.close();
            }
            }catch(Exception ex){
             out.println(ex);
            }
            %>
    </body>
</html>