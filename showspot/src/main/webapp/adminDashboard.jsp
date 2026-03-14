<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
</head>
<body>

    <h2>Welcome Admin 🛡️</h2>

    <p>
        Hello,
        <strong>${sessionScope.user.name}</strong>
    </p>

    <p>Email: ${sessionScope.user.email}</p>
    <p>Role: ${sessionScope.user.role}</p>

    <hr>

    <h3>Admin Controls</h3>
    <ul>
        <li>Manage Users</li>
        <li>View Reports</li>
        <li>System Settings</li>
    </ul>

    <br>

    <a href="logout">Logout</a>

</body>
</html>
