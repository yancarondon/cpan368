<%@ page contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Registration Page</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>

<div align="center">
    <h1>Registration Page</h1>

    <form name="registrationForm" action="<%=request.getContextPath()%>/RegistrationServlet" method="post">
        <table style="width: 80%">
            <tr>
                <td>UserName</td>
                <td>
                    <input type="text" name="username" required pattern=".{1,10}" aria-describedby="usernameError" />
                </td>
                <td>
                    <span id="usernameError" class="error">*User Name should not be blank<br>*User Name should not exceed 10 characters</span>
                </td>
            </tr>
            <tr>
                <td>Password</td>
                <td>
                    <input type="password" name="password" required pattern="[A-Za-z0-9$_]{1,10}" aria-describedby="passwordError" />
                </td>
                <td>
                    <span id="passwordError" class="error">*Password should not be blank<br>*Password should not exceed 10 characters<br>*Password should contain only letters, digits, $ or _</span>
                </td>
            </tr>
            <tr>
                <td>ReType Password</td>
                <td>
                    <input type="password" name="retypePassword" required pattern=".{1,10}" aria-describedby="retypePasswordError" />
                </td>
                <td>
                    <span id="retypePasswordError" class="error">*Enter correct password</span>
                </td>
            </tr>
            <tr>
                <td>Mobile Number</td>
                <td>
                    <input type="text" name="mobile" required pattern="^[0-9]{10}$" aria-describedby="mobileError" />
                </td>
                <td>
                    <span id="mobileError" class="error">*Mobile Number should not be blank<br>*Mobile Number should be exactly 10 digits</span>
                </td>
            </tr>
            <tr>
                <td>Email Id</td>
                <td>
                    <input type="text" name="email" required pattern="^[^\s@]+@[^\s@]+\.[^\s@]+$" aria-describedby="emailError" />
                </td>
                <td>
                    <span id="emailError" class="error">*Email ID should not be blank<br>*Enter valid Email Id</span>
                </td>
            </tr>
        </table>
        <input type="submit" value="Submit" />
    </form>
</div>

</body>
</html>
