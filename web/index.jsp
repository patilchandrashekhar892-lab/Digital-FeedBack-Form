<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Digital Feedback System - Home</title>

    <style>
        /* General body styles */
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: url('images/feedback1.jpg') no-repeat center center fixed; /* Replace with actual image */
            background-size: cover;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Dark overlay */
        .overlay {
            background-color: rgba(0, 0, 0, 0.5);
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1;
        }

        /* Container for content */
        .container {
            position: relative;
            z-index: 2;
            max-width: 900px;
            margin: auto;
            margin-top: auto; /* Push container down */
            margin-bottom: 60px; /* Space above footer */
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        }

        h1 {
            color: #007bff;
            margin-bottom: 40px;
        }

        /* Button container stacked vertically */
        .btn-container {
            display: flex;
            flex-direction: column;
            gap: 20px;
            align-items: center;
        }

        /* Buttons style */
        .btn {
            width: 100%;
            max-width: 300px;
            background: #007bff;
            padding: 20px;
            text-decoration: none;
            color: #fff;
            border-radius: 8px;
            font-size: 20px;
            transition: 0.3s;
            text-align: center;
        }

        .btn:hover {
            background: #0056b3;
        }

        /* Footer styling */
        footer {
            position: fixed;
            bottom: 10px;
            width: 100%;
            text-align: center;
            color: white;
            font-size: 14px;
            z-index: 2;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .btn {
                max-width: 100%;
            }
        }
    </style>
</head>
<body>

    <div class="overlay"></div>

    <div class="container">
        <h1>Digital Feedback Form</h1>

        <div class="btn-container">
            <a href="feedbackform1.jsp" class="btn">Add New Feedback</a>
            <a href="view-feedback.jsp" class="btn">View All Feedback</a>
        </div>
    </div>

    <footer>
        © 2025 Feedback Form
    </footer>

</body>
</html>
