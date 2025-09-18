<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #ecf0f1;
        margin: 0;
        padding: 0;
        display: flex;
    }

    /* Sidebar */
    .sidebar {
        width: 250px;
        background: #2c3e50;
        color: white;
        height: 100vh;
        padding: 20px;
        box-shadow: 2px 0 10px rgba(0,0,0,0.2);
        position: fixed;
    }

    .sidebar h2 {
        text-align: center;
        margin-bottom: 40px;
        font-size: 22px;
    }

    .sidebar a {
        display: block;
        margin: 12px 0;
        text-decoration: none;
        background: #3498db;
        color: white;
        padding: 12px;
        border-radius: 8px;
        text-align: center;
        font-weight: bold;
        transition: all 0.3s ease;
    }

    .sidebar a:hover {
        background: #2980b9;
        transform: translateX(5px);
    }

    .sidebar .logout {
        background: #e74c3c;
    }

    .sidebar .logout:hover {
        background: #c0392b;
    }

    /* Main content */
    .main {
        margin-left: 250px;
        padding: 40px;
        flex: 1;
    }

    .main h1 {
        color: #2c3e50;
        margin-bottom: 20px;
    }

    .welcome-box {
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        text-align: center;
    }

    .welcome-box h2 {
        color: #34495e;
        margin-bottom: 10px;
    }

    .welcome-box p {
        color: #7f8c8d;
        font-size: 15px;
    }
</style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Employee Manager</h2>
        <a href="adduser">Insert</a>
        <a href="up">Update</a>
        <a href="delpage">Delete</a>
        <a href="selpage">Select</a>
        <a href="selAllpage">Select All</a>
        <a href="propage">Profile</a>
        <a href="">Login Employee All</a>
        <a href="logout" class="logout">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main">
        <h1>Dashboard</h1>

        <div class="welcome-box">
            <h2>Welcome to Employee Manager</h2>
            <p>Select an option from the sidebar to manage employees.</p>
        </div>
    </div>

</body>
</html>
