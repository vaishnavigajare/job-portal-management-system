<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String msg = (String) request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Job</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(to right, #36d1dc, #5b86e5);
    margin: 0;
    padding: 0;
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
    width: 350px;
    border-radius: 15px;
    box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

input, textarea {
    width: 100%;
    padding: 10px;
    margin: 8px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    padding: 10px;
    background: #36d1dc;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
}

button:hover {
    background: #2bb3c0;
}

.message {
    text-align: center;
    padding: 10px;
    margin-bottom: 10px;
    border-radius: 8px;
    background: #ccffcc;
    color: #006600;
}
</style>

</head>
<body>

<div class="container">
    <div class="card">

        <h2>Add Job</h2>

        <!-- Success Message -->
        <% if(msg != null){ %>
            <div class="message"><%= msg %></div>
        <% } %>

        <form action="AddJobServlet" method="post">

            <input type="text" name="title" placeholder="Job Title" required>

            <textarea name="description" placeholder="Job Description" rows="3" required></textarea>

            <input type="text" name="company" placeholder="Company Name" required>

            <button type="submit">Add Job</button>

        </form>

    </div>
</div>

</body>
</html>