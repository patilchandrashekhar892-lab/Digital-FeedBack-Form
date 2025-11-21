<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leave Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
            background-image:url("images/img1.jpg");
            display: flex;
            justify-content: center;
            background-size: cover;
        }
        header {
            background-color: #007bff;
            color: white;
            padding: 15px;
            text-align: center;
        }
        nav {
            background-color: #343a40;
            padding: 10px;
        }
        nav ul {
            list-style: none;
            padding: 0;
            margin: 0;
            text-align: center;
        }
        nav ul li {
            display: inline-block;
            margin: 0 15px;
        }
        nav ul li a {
            color: white;
            text-decoration: none;
            padding: 10px 15px;
            font-size: 18px;
        }
        nav ul li a:hover {
            background-color: #007bff;
            border-radius: 5px;
        }
        .container {
            width: 80%;
            margin: 0 auto;
            padding: 20px;
        }
        .dashboard {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }
        .dashboard .box {
            background-color: white;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border-radius: 5px;
            width: 22%;
            text-align: center;
        }
        .dashboard .box h3 {
            font-size: 24px;
            color: #007bff;
        }
        .dashboard .box p {
            font-size: 18px;
        }
        .quick-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 40px;
        }
        .quick-actions .action-box {
            background-color: white;
            padding: 20px;
            width: 48%;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border-radius: 5px;
        }
        .quick-actions .action-box h4 {
            font-size: 20px;
            color: #007bff;
        }
        .recent-activity {
            margin-top: 40px;
        }
        .recent-activity h3 {
            color: #007bff;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table th, table td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }
        table th {
            background-color: #f2f2f2;
        }
        footer {
            background-color: #343a40;
            color: white;
            padding: 20px;
            text-align: center;
            margin-top: 40px;
        }
    </style>
</head>
<body>
   
<header>
    <h1>Leave Management System</h1>
    
</header>
<nav>
    <ul>
        <li><a href="home.jsp">Home</a></li>
        <li><a href="empreg.jsp">login here</a></li>
        <li><a href="Apply_leave.jsp">Apply for Leave</a></li>
          <li><a href="status.jsp">Profile</a></li>
    </ul>
</nav>
</body>
</html>
