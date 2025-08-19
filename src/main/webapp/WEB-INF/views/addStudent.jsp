<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Add Student</title>
    <link href="/css/style.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <script src="/js/validate.js"></script>
</head>
<body>

    <div class="form-card">
        <h2 class="text-center">Add Student</h2>

        <form id="studentForm" action="/add" method="post" onsubmit="return validateForm()" onreset="clearAllErrors()">
            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" class="form-control" onkeyup="clearError(this)">
                <span id="nameError" class="error"></span>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="text" name="email" class="form-control" onkeyup="clearError(this)">
                <span id="emailError" class="error"></span>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-success px-4">Save</button>
                <button type="reset" class="btn btn-secondary px-4 ms-2">Reset</button>
            </div>
        </form>
    </div>

  
</body>
</html>
