<%-- 
    Document   : loginuserside
    Created on : 3 Dec, 2024, 7:36:28 PM
    Author     : Nilesh
--%>
<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<%
//     HttpSession userSession = request.getSession();
    int f = 0;
    String u = request.getParameter("email");
    String p = request.getParameter("password");
    

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "1234");
             PreparedStatement ps = con.prepareStatement("SELECT password FROM usereg WHERE email = ?")) {

            // Set email parameter
            ps.setString(1, u);

            // Execute the query
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedPassword = rs.getString("password");

                    // Compare passwords (consider hashing for production)
                    if (p.equals(storedPassword)) {
                        f = 1;
                    }
                }
            }
        }

        // Redirect based on authentication result
        if (f == 1) {
            session.setAttribute("email", u);
            response.sendRedirect("home.jsp");
        } else {
            response.sendRedirect("login1.jsp?error=invalidCredentials");
        }
    } catch (Exception e) {
        e.printStackTrace(); // Log exception for debugging
        response.sendRedirect("login1.jsp?error=internalError");
    }
%>