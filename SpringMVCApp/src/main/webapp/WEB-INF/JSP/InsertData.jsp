<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        padding: 20px;
    }
    h1 {
        text-align: center;
    }
    form {
        background: white;
        max-width: 350px;
        margin: auto;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    input[type="text"], input[type="submit"] {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    input[type="submit"] {
        background: #28a745;
        color: white;
        border: none;
        cursor: pointer;
    }
    input[type="submit"]:hover {
        background: #218838;
    }
</style>
</head>
<body>

<h1 style="color:green">${successMsg}</h1>
<h1 style="color:red">${errMsg}</h1>

<form action="insert">
<h1>Insert Data</h1>
    ID: <input type="text" name="id" /><br><br>
    Name: <input type="text" name="name" /><br><br>
    Salary: <input type="text" name="sal" /><br><br>
    <input type="submit" value="Submit" /><br><br>
</form>

</body>
</html>
