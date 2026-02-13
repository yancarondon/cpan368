<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Registration Successful</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
<div align="center">
    <h1>Registration Successful!</h1>
    <p>Details you entered:</p>
    <table style="width:50%; text-align:left; margin: 0 auto;">
        <tr>
            <td>Username:</td>
            <td><%= ((model.Registration)request.getAttribute("registration")).getUsername() %></td>
        </tr>
        <tr>
            <td>Mobile Number:</td>
            <td><%= ((model.Registration)request.getAttribute("registration")).getMobile() %></td>
        </tr>
        <tr>
            <td>Email:</td>
            <td><%= ((model.Registration)request.getAttribute("registration")).getEmail() %></td>
        </tr>
    </table>
    <br>
    <a href="registration.jsp">Register Another User</a>
</div>
</body>
</html>