<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Employees</title>
<style>
    table {
        border-collapse: collapse;
        width: 80%;
        margin: auto;
    }
    th, td {
        border: 1px solid #ccc;
        padding: 8px;
        text-align: center;
    }
    th {
        background-color: #f2f2f2;
    }
    .btn-insert {
        display: block;
        width: 120px;
        margin: 20px auto;
        padding: 10px;
        background: #28a745;
        color: white;
        text-align: center;
        text-decoration: none;
        border-radius: 5px;
    }
    .btn-insert:hover {
        background: #218838;
    }
</style>
</head>
<body>

<h2 style="text-align:center;">Employee List</h2>

<!-- Insert Button -->
<a href="register_emp" class="btn-insert">Insert Employee</a>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Salary</th>
    </tr>
    <c:forEach var="emp" items="${emplist}">
        <tr>
            <td>${emp.id}</td>
            <td>${emp.name}</td>
            <td>${emp.sal}</td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
