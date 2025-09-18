<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<h1 style="color:green">${successMsg}</h1>
<h1 style="color:red">${errMsg}</h1>

<form action="del" method="post">

    <input type="text" placeholder="Enter Id" name="id"><br><br>
    
    <input type="submit">
</form>

</body>
</html>