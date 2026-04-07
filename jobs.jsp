<%@ page import="java.sql.*, com.profound.DBConnection" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Jobs</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
    margin: 0;
    padding: 20px;
}

h2 {
    text-align: center;
}

.search-box {
    text-align: center;
    margin-bottom: 20px;
}

.search-box input[type="text"] {
    padding: 8px;
    width: 250px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

.search-box input[type="submit"] {
    padding: 8px 15px;
    background: #667eea;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
}

th {
    background: #667eea;
    color: white;
    padding: 10px;
}

td {
    padding: 10px;
    text-align: center;
}

tr:nth-child(even) {
    background: #f2f2f2;
}

input[type="file"] {
    margin-bottom: 5px;
}

button, input[type="submit"] {
    padding: 6px 10px;
    background: #667eea;
    color: white;
    border: none;
    border-radius: 5px;
}

.message {
    text-align: center;
    margin-bottom: 10px;
    font-weight: bold;
    padding: 10px;
    border-radius: 5px;
}

.success {
    background: #d4edda;
    color: #155724;
}

.error {
    background: #f8d7da;
    color: #721c24;
}
</style>

</head>
<body>

<h2>Available Jobs</h2>

<!-- 🔍 Search -->
<div class="search-box">
<form method="get" action="jobs.jsp">
    <input type="text" name="keyword" placeholder="Search jobs (title/company/location)">
    <input type="submit" value="Search">
</form>
</div>

<%
String keyword = request.getParameter("keyword");

// Messages
String msg = (String) session.getAttribute("msg");
String error = (String) session.getAttribute("error");
%>

<!-- ✅ Message UI -->
<% if(msg != null){ %>
    <div id="msgBox" class="message success"><%= msg %></div>
<% session.removeAttribute("msg"); } %>

<% if(error != null){ %>
    <div id="msgBox" class="message error"><%= error %></div>
<% session.removeAttribute("error"); } %>

<table>
<tr>
<th>Title</th>
<th>Description</th>
<th>Company</th>
<th>Location</th>
<th>Salary</th>
<th>Apply</th>
</tr>

<%
Connection con = DBConnection.getConnection();
PreparedStatement ps;

// 🔥 Search logic
if(keyword != null && !keyword.trim().isEmpty()){

    ps = con.prepareStatement(
    "SELECT * FROM jobs WHERE title LIKE ? OR company LIKE ? OR location LIKE ?");

    String search = "%" + keyword + "%";

    ps.setString(1, search);
    ps.setString(2, search);
    ps.setString(3, search);

} else {

    ps = con.prepareStatement("SELECT * FROM jobs");
}

ResultSet rs = ps.executeQuery();

boolean hasData = false;

while(rs.next()){
    hasData = true;
%>

<tr>
<td><%= rs.getString("title") %></td>
<td><%= rs.getString("description") %></td>
<td><%= rs.getString("company") %></td>
<td><%= rs.getString("location") %></td>
<td><%= rs.getString("salary") %></td>

<td>
<form action="ApplyServlet" method="post" enctype="multipart/form-data">
<input type="hidden" name="jobId" value="<%= rs.getInt("id") %>">

<input type="file" name="resume" required><br>

<input type="submit" value="Apply">
</form>
</td>

</tr>

<%
}

if(!hasData){
%>

<tr>
<td colspan="6" style="color:red;">No Jobs Found</td>
</tr>

<%
}

con.close();
%>

</table>

<!-- 🔥 Auto Hide Message -->
<script>
setTimeout(function(){
    var msg = document.getElementById("msgBox");
    if(msg){
        msg.style.transition = "opacity 0.5s";
        msg.style.opacity = "0";
        setTimeout(() => msg.style.display="none", 500);
    }
}, 3000);
</script>

</body>
</html>