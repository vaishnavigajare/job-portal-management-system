<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String msg = (String) request.getAttribute("msg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background: linear-gradient(to right, #4facfe, #00f2fe);
}

.card{
    border-radius: 15px;
}

h3{
    font-weight: bold;
}
</style>

</head>
<body>

<div class="container mt-5">
    <div class="col-md-4 mx-auto">
        <div class="card p-4 shadow">

            <h3 class="text-center mb-3">Create Account</h3>

            <!-- Success/Error Message -->
            <% if(msg != null){ %>
                <div class="alert alert-info text-center">
                    <%= msg %>
                </div>
            <% } %>

            <form action="RegisterServlet" method="post">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Enter your name" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Minimum 6 characters" required minlength="6">
                </div>

                <button type="submit" class="btn btn-primary w-100">Register</button>

            </form>

            <p class="text-center mt-3">
                Already have account? 
                <a href="login.jsp" class="text-decoration-none">Login</a>
            </p>

        </div>
    </div>
</div>

</body>
</html>