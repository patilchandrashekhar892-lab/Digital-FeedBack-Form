<%-- 
    Document   : empreg
    Created on : 4 Feb, 2025, 1:45:20 PM
    Author     : Avdhut
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
         <style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        background-image:url("images/img5.jpg");
        background-repeat: no-repeat;
        background-size: cover;
        
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }
    .registration-form {
        background-color: #ffffff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
       backdrop-filter:froasted glass;
    }
    h2 {
        margin-bottom: 20px;
        text-align: center;
    }
    table {
        width: 100%;
        margin-bottom: 20px;
    }
    td {
        padding: 10px;
    }
    input[type="text"],
    input[type="email"],
    input[type="password"],
    select {
        width: 100%;
        padding: 8px;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    input[type="submit"] {
        width: 100%;
        padding: 10px;
        background-color: #4CAF50;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
    }
    input[type="submit"]:hover {
        background-color: #45a049;
    }
</style>
</head>
<body>
    <div class="registration-form">
        <h2>Registration Page</h2>
        <form action="use_regback.jsp" method="post">
            <table>
                <tr>
                    <td>First Name:</td>
                    <td><input type="text" name="firstName" required></td>
                </tr>
                <tr>
                    <td>Last Name:</td>
                    <td><input type="text" name="lastName" required></td>
                </tr>
                <tr>
                    <td>Email:</td>
                    <td><input type="email" name="email" required></td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td><input type="password" name="password" required></td>
                </tr>
                <tr>
                    <td>Confirm Password:</td>
                    <td><input type="password" name="confirmPassword" required></td>
                </tr>
                <tr>
                    <td>Department:</td>
                    <td>
                        <select name="department" required>
                            <option value="HR">HR</option>
                            <option value="Finance">Finance</option>
                            <option value="Engineering">Engineering</option>
                            <option value="Sales">Sales</option>
                            <option value="Marketing">Marketing</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Role:</td>
                    <td>
                        <p>Employee</p>
                        <select name="role" required>
                            <option value="Other">Other</option>
                            <option value="Employee">Employee</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" value="Register">
                    </td>
                </tr>
            </table>
            <b>Already Registered <a href="Login.jsp">Login Here</a>
                
        </form>
    </div>


    </body>
</html>
