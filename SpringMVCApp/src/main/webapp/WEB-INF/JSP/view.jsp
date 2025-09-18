<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <!-- For JSTL support -->
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Details</title>
<style>
    table {
        border-collapse: collapse;
        width: 50%;
        margin: 20px auto;
    }
    th, td {
        padding: 8px 12px;
        border: 1px solid #333;
        text-align: left;
    }
</style>
</head>
<body>

<c:if test="${not empty emp}">
    <h2 style="text-align:center;"> Employee Details</h2>
    <table>
        <tr>
            <th>ID</th>
            <td>${emp.id}</td>
        </tr>
        <tr>
            <th>Name</th>
            <td>${emp.name}</td>
        </tr>
        <tr>
            <th>Salary</th>
            <td>${emp.sal}</td>
        </tr>
    </table>
</c:if>

<c:if test="${not empty errMsg}">
    <h3 style="color:red; text-align:center;">${errMsg}</h3>
</c:if>

</body>
</html>
