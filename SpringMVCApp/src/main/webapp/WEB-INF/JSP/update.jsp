<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Salary</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f8f9fa;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .form-container {
        background: white;
        padding: 25px 30px;
        border-radius: 10px;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        width: 350px;
    }
    h1 {
        text-align: center;
        font-size: 22px;
    }
    .success {
        color: green;
        text-align: center;
        margin-bottom: 10px;
    }
    .error {
        color: red;
        text-align: center;
        margin-bottom: 10px;
    }
    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border-radius: 5px;
        border: 1px solid #ccc;
        font-size: 14px;
    }
    input[type="submit"] {
        width: 100%;
        background: #28a745;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }
    input[type="submit"]:hover {
        background: #218838;
    }
</style>
</head>
<body>

<div class="form-container">
    <h1>Update Salary</h1>

    <c:if test="${not empty successMsg}">
        <div class="success">${successMsg}</div>
    </c:if>
    <c:if test="${not empty errMsg}">
        <div class="error">${errMsg}</div>
    </c:if>

    <form action="up">
        <input type="text" placeholder="Enter Employee ID" name="id" required>
        <input type="text" placeholder="Enter New Name" name="name" required>
        <input type="text" placeholder="Enter New Salary" name="sal" required>
        <input type="submit" value="Update">
    </form>
</div>

</body>
</html>
