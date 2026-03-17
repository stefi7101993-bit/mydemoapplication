<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
<title>Insert title here</title>
 <style>
        body {
            background-color: #f8f9fa;
            padding-top: 50px;
        }
        .form-login {
            max-width: 550px;
            padding: 15px;
            margin: auto;
        }
        .form-login .form-control {
            position: relative;
            box-sizing: border-box;
            height: auto;
            padding: 10px;
            font-size: 16px;
        }
    </style>
</head>
<body>

<form action="loginAction"  class="form-login" method="POST" >
<h3 style=" color: navy;
            font-family: georgia;  font-weight: bold;">LOGIN TO DEMO APPLICATION</h3>
Enter your user name:<input type="text" name="name" class="form-control" required><br>
Enter your password:<input type="password" name="pwd" class="form-control" required><br>
<input type="submit" value="LOGIN"  class="btn btn-primary" style="width: 520px; height: 50px;  font-weight: bold;">
<% 
System.out.println("Inside Login jsp");
%>
</form>
<form class="form-login">
<input type="submit" value="SIGN UP"  class="btn btn-primary" style="width: 520px; height: 50px;  font-weight: bold;"><br>
</form>

</body>
</html>