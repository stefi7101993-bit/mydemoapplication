package com.inmakes.login.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDao {

	String url="jdbc:mysql://localhost:3306/jdbcexample";
	String username="root";
	String password="Qwerty123";
	//String sql="SELECT COUNT(*) FROM login_details WHERE username = ? AND password = ?";
	
	public boolean check(String name, String pwd) {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection(url,username,password);
			//String query="select * from login_details where username ='"+name+"'AND password = '"+pwd+"'";
			String query="select * from login_details where username = ? AND password = ?;";

			PreparedStatement st=conn.prepareStatement(query);
			st.setString(1,name);
			 st.setString(2,pwd);
			System.out.println("Inside DAO ");

			System.out.println(query);
			ResultSet rs =st.executeQuery();

			System.out.println("Inside DAO before IF ");
			if(rs.next()) {

				System.out.println("Inside DAO inside IF ");
				return true;
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}
	
}
