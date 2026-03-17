package com.inmakes.login;

import java.io.IOException;

import com.inmakes.login.dao.LoginDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/loginAction")
public class LoginServlet extends HttpServlet {
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			
			String name=request.getParameter("name");
			String password=request.getParameter("pwd");
			
			LoginDao dao = new LoginDao();
			System.out.println("Inside Login servlet");
			if(dao.check(name, password)) {
					HttpSession session = request.getSession();
					session.setAttribute("user", name);
					System.out.println("Inside Login servlet IF");
					response.sendRedirect("Home.jsp");
			}
			else {
				System.out.println("Inside Login servlet ELSE");				response.sendRedirect("Login.jsp");
			}
	}


}
