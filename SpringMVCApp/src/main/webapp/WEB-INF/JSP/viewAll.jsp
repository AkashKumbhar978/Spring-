<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Employees</title>

    <!-- Bootstrap 5 -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
          <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
          

    <script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body { background:#f8f9fa; }
        .container-narrow { max-width: 900px; }
        .fa { cursor:pointer; }
        
        .eye{
         margin:20px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark">
  <div class="container container-narrow">
    <a class="navbar-brand" href="<c:url value='/selAllpage'/>">
      Employee Manager
    </a>
  </div>
</nav>

<div class="container container-narrow py-4">

  <!-- Messages -->
  <c:if test="${not empty successMsg}">
    <div class="alert alert-success">${successMsg}</div>
  </c:if>
  <c:if test="${not empty errMsg}">
    <div class="alert alert-danger">${errMsg}</div>
  </c:if>

  <h3>All Employees</h3>
  
  <div class="eye">


<h1>Search Employee By Id</h1>

<h1 style="color:green">${successMsg}</h1>
<h1 style="color:red">${errMsg}</h1>

<form action="sel">

    <input type="text" placeholder="Enter Id" name="id"><br><br>
    
    <input type="submit">
</form>


<br>



</div>
  

  <!-- Employee Table -->
  <div class="table-responsive">
    <table class="table table-striped table-bordered">
      <thead class="table-light">
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Salary</th>
        <th>Delete</th>
        <th>Edit</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="emp" items="${emplist}">
        <tr>
          <td>${emp.id}</td>
          <td>${emp.name}</td>
          <td>${emp.sal}</td>
          
          <td class="text-center">
            <i class="fa fa-trash text-danger delete" data-id="${emp.id}"></i>
          </td>
          
          <td class="text-center">
            <a href="<c:url value='/edit'><c:param name='id' value='${emp.id}'/></c:url>">
              <i class="fa fa-pencil text-primary"></i>
            </a>
          </td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </div>

  <!-- Hidden Delete Form -->
  <form action="<c:url value='/del'/>" id="DeleteForm" method="post">
    <input type="hidden" id="DeleteId" name="id">
  </form>
</div>


<div class="mb-3">
    <a href="<c:url value='/adduser'/>" class="btn btn-success">
        <i class="fa fa-plus"></i> Add Employee
    </a>
</div>




<script>
$(function(){
  $(".delete").on("click", function(){
    var id = $(this).data("id");
    if(confirm("Delete employee ID " + id + "?")){
      $("#DeleteId").val(id);
      $("#DeleteForm").submit();
    }
  });
});
</script>

</body>
</html>
