<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Employees</title>

    <!-- Font Awesome (you already use 4.7) -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Bootstrap 5 -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body { background:#f8f9fa; }
        .navbar-brand { font-weight:600; }
        .fa { margin-right:6px; }
        table { background:#fff; }
        .delete, .edit { cursor:pointer; }
        .container-narrow { max-width: 1000px; }
    </style>
</head>
<body>

<!-- Top Navbar with Profile dropdown -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container-fluid container-narrow">
    <a class="navbar-brand" href="<c:url value='/selAllpage'/>">
      <i class="fa fa-database"></i> Employee Manager
    </a>

    <div class="ms-auto d-flex align-items-center gap-3">
      <!-- (Optional) Greeting / username -->
      <span class="text-light small">
        <i class="fa fa-user"></i>
        <c:out value="${sessionScope.username != null ? sessionScope.username : 'Guest'}"/>
      </span>

      <!-- Profile dropdown -->
      <div class="dropdown">
        <a class="btn btn-secondary dropdown-toggle" href="#" role="button"
           id="profileDropdown" data-bs-toggle="dropdown" aria-expanded="false">
          <i class="fa fa-user-circle"></i> Profile
        </a>
        <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileDropdown">
          <li><a class="dropdown-item" href="<c:url value='/profile'/>">
              <i class="fa fa-id-card"></i> View Profile</a></li>
          <li><a class="dropdown-item" href="<c:url value='/settings'/>">
              <i class="fa fa-cog"></i> Settings</a></li>
          <li><hr class="dropdown-divider"></li>

          <!-- If you use Spring Security logout via POST, use a form (shown below in comments) -->
          <li><a class="dropdown-item text-danger" href="<c:url value='/logout'/>">
              <i class="fa fa-sign-out"></i> Logout</a></li>
        </ul>
      </div>
    </div>
  </div>
</nav>

<div class="container container-narrow py-4">

  <!-- Flash messages (optional) -->
  <c:if test="${not empty successMsg}">
    <div class="alert alert-success" role="alert">${successMsg}</div>
  </c:if>
  <c:if test="${not empty errMsg}">
    <div class="alert alert-danger" role="alert">${errMsg}</div>
  </c:if>

  <h2 class="mb-3">All Employee Records</h2>

  <!-- Your table as-is (I only wrapped it in a .table-responsive + .table classes for nicer look) -->
  <div class="table-responsive">
    <table class="table table-striped table-bordered align-middle">
      <thead class="table-light">
      <tr>
        <th style="width:80px;">ID</th>
        <th>Name</th>
        <th style="width:120px;">Salary</th>
        <th style="width:80px;">Delete</th>
        <th style="width:80px;">Edit</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="emp" items="${emplist}">
        <tr>
          <td>${emp.id}</td>
          <td>${emp.name}</td>
          <td>${emp.sal}</td>
          <td class="text-center">
            <i class="fa fa-trash delete text-danger" title="Delete" data-id="${emp.id}"></i>
          </td>
          <td class="text-center">
            <!-- Use your existing edit flow (GET /edit?id=...) -->
            <a href="<c:url value='/edit'><c:param name='id' value='${emp.id}'/></c:url>" title="Edit">
              <i class="fa fa-pencil edit text-primary"></i>
            </a>
          </td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </div>

  <!-- Hidden Delete Form (POST) -->
  <form action="<c:url value='/del'/>" id="DeleteForm" method="post">
    <input type="hidden" id="DeleteId" name="id" value="">
    <!-- If Spring Security CSRF is enabled -->
    <c:if test="${not empty _csrf}">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
    </c:if>
  </form>
</div>

<script>
$(function(){
  $(".delete").on("click", function(){
    var id = $(this).data("id");
    if(confirm("Are you sure you want to delete employee ID " + id + "?")){
      $("#DeleteId").val(id);
      $("#DeleteForm").submit();
    }
  });
});
</script>

</body>
</html>
