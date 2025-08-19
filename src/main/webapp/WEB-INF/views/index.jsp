<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Student List</title>
    <link href="/css/style.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="container mt-4">
    <h2 class="text-center">Student List</h2>
    <a href="/add" class="btn btn-primary mb-3">Add Student</a>

    <table class="table table-bordered table-striped">
        <tr>
            <th>Name</th>
            <th>Email</th>
        </tr>
        <c:forEach var="s" items="${students}">
            <tr>
                <td>${s.name}</td>
                <td>${s.email}</td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
