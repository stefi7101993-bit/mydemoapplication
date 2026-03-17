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
        .tiles-container {
		    display: flex;
		    flex-wrap: wrap;
		    gap: 20px;
		}
		.tile {
		    flex: 1 0 300px;
		    background-color: #add8e6;
		    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
		    padding: 20px;
		    border-radius: 10px;
		    transition: transform 0.3s ease-in-out;
		}
		.tile:hover {
		    transform: scale(1.05);
		}     
    </style>
    </head>
<body>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");//HTTP 1.0
response.setHeader("Expires", "0");//Proxies

if(session.getAttribute("user")==null){
	response.sendRedirect("Login.jsp");
}
 %>
<main>
    <section class="tiles-container">
       	<div class="container">
          
			<h3 style="color: navy;
            font-family: georgia;  font-weight: bold; max-width: 600px;
            text-align: center;">ABOUT US</h3>
      <br>
 	
 	<div class="tile">	
     <a href="Location.jsp">  <strong>STORE LOCATION</strong></a>
          </div><br>
    <div class="tile">	
      <a href="https://www.instagram.com/inmakeslearninghub?utm_source=ig_web_button_share_sheet&igsh=ZDNlZDc0MzIxNw==">
       <strong>INSTA HANDLE</strong></a>
        </div><br>
    <div class="tile">
		<a href="https://chat.whatsapp.com/ED5OOCfXmiP9DcrKzONzBr"><strong>CONTACT US</strong></a>
        </div><br>
        <br>
<form action="LogoutServlet">
<input type="submit" value="LOGOUT" class="btn btn-info btn-lg" style="width: 465px; height: 50px; color:white; font-weight: bold;">
</form> 
        
  </div>
</section>
</main>
      
  </body>
</html>