<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Form</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f5f7fa;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .login-box {
        background: #fff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        width: 300px;
        text-align: center;
    }

    h1 {
        margin-bottom: 20px;
        color: #2c3e50;
    }

    input[type="text"], 
    input[type="password"] {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border: 1px solid #ccc;
        border-radius: 4px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        width: 100%;
        background: #3498db;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        transition: background 0.3s;
    }

    input[type="submit"]:hover {
        background: #2980b9;
    }

    p {
        margin-top: 15px;
        font-size: 14px;
    }

    a {
        color: #3498db;
        text-decoration: none;
        font-weight: bold;
    }

    a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="login-box">
    <h1>Login</h1>
    <form action="doLogin">
        <input type="text" name="Name" placeholder="Enter Username Here" required /><br><br>
        <input type="password" name="pwd" placeholder="Enter Password Here" required /><br><br>
        <input type="submit" value="Submit" /><br><br>
        <p>Create New Account Here <a href="Sign_Up.jsp">Sign Up ?</a></p>
    </form>
</div>

</body>
</html>
