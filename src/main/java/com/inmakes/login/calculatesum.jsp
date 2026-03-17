<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body bgcolor='blue'>
<%

int num1 = Integer.parseInt(request.getParameter("fnum"));
int num2 = Integer.parseInt(request.getParameter("snum"));

int sum=num1+num2;

out.println("Sum="+sum);

%>
</body>
</html>