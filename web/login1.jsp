<%-- 
    Document   : login
    Created on : Feb 5, 2025, 3:35:34 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Laundry Service Login</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url("images/img1.jpg") ;
            background-repeat: no-repeat;
            background-size:  100%;
            background-position: center;
            height: 100vh;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            
        }

        .container {
            width: 20%;
            margin: 100px auto;
            padding: 40px;
            background-color: rgba(255,255,255,0.2);
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
            border-radius: 10px;
            backdrop-filter:froasted glass;
            text-align: center;
        }

        h1 {
            text-align: center;
            color: #56786e;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-size: 20px;
            color:#4a4d46;
            float:left;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 15px;
            box-sizing: border-box;
        }

        button {
            background-color:#1869db;
            color:#20262e;
            padding: 10px 20px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            width: 50%;
            margin-top: 20px;
            font-size: 20px;
            
        }

        button:hover {
            background-color: #0f55b8;
        }

        .footer {
            text-align: center;
            margin-top: 20px;
            font-size: 20px;
        }

        .footer a {
            color:#5322f5;
            text-decoration: none;
        }

        .footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>LOGIN</h1>
    <form action="logincode1.jsp" method="POST">
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
        </div>

        <div class="form-group">
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
        </div>

        <button type="submit">Login</button>
    </form>

    <div class="footer">
        <p>Don't have an account? <a href="register.jsp">Register here</a></p>
    </div>
</div>

</body>
</html>