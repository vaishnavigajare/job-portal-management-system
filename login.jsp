<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String error = request.getParameter("error");
    String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #667eea, #764ba2);
}

.container {
    width: 100%;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: white;
    padding: 30px;
    width: 300px;
    border-radius: 15px;
    box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    text-align: center;
}

h2 {
    margin-bottom: 20px;
}

input {
    width: 90%;
    padding: 10px;
    margin: 10px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    padding: 10px;
    background: #667eea;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
}

button:hover {
    background: #5a67d8;
}

a {
    text-decoration: none;
    color: #667eea;
}

.message {
    padding: 10px;
    margin-bottom: 10px;
    border-radius: 8px;
}

.error {
    background: #ffcccc;
    color: #b30000;
}

.success {
    background: #ccffcc;
    color: #006600;
}
</style>

</head>
<body>

<div class="container">
    <div class="card">

        <h2>Login</h2>

        <!-- Error Message -->
        <% if(error != null){ %>
            <div class="message error">
                Invalid Email or Password
            </div>
        <% } %>

        <!-- Success Message -->
        <% if(success != null){ %>
            <div class="message success">
                Registration Successful! Please Login
            </div>
        <% } %>

        <form action="LoginServlet" method="post">

            <input type="email" name="email" placeholder="Enter Email" required>

            <input type="password" name="password" placeholder="Enter Password" required>

            <button type="submit">Login</button>

        </form>

        <p>
            Don't have account? <a href="register.jsp">Register</a>
        </p>

    </div>
</div>

</body>
</html>