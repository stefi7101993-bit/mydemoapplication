<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
   

<style>
        body {
            background-color: #f8f9fa;
            padding-top: 50px;
        }
        .container {
            max-width: 600px;
            text-align: center;
        }
        
    </style>
</head>
<body>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");//HTTP 1.1
response.setHeader("Pragma", "no-cache");//HTTP 1.0
response.setHeader("Expires", "0");//Proxies

if(session.getAttribute("user")==null){
	response.sendRedirect("Login.jsp");
}
 %>
<div class="container">
        <h2 style="color: navy;
            font-family: georgia;  font-weight: bold;">Dashboard</h2>
       <h4 style="color: navy;
            font-family: georgia;  font-weight: bold;"> Welcome ${user} to my Demo Application!!!!!</h4>
      <br>
      
<form action="Products.jsp">
	<input type="submit" value="PRODUCTS"  class="btn btn-primary" style="width: 150px; height: 100px; font-weight: bold;"><br><br>
</form>

<form action="Reviews.jsp">
	<input type="submit" value="REVIEWS"  class="btn btn-primary" style="width: 150px; height: 100px; font-weight: bold;"><br><br>
</form>

<form action="AboutUs.jsp">
	<input type="submit" value="ABOUT US"  class="btn btn-primary" style="width: 150px; height: 100px; font-weight: bold;"><br><br>
</form>

<br>
<form action="LogoutServlet">
<input type="submit" value="LOGOUT" class="btn btn-info btn-lg" style="width: 465px; height: 50px; color:white; font-weight: bold;">
</form>     
      </div>

</body>
</html>