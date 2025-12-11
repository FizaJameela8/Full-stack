package com.connector;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class  Connector{
	public static Connection reqcon() {
		Connection con=null;
		String url="jdbc:mysql://localhost:3306/blog";
		String user="root";
		String pass="tiger";
		try {
		  Class.forName("com.mysql.cj.jdbc.Driver");
		  con=DriverManager.getConnection(url,user,pass);
		}catch(ClassNotFoundException |SQLException  e){
			e.printStackTrace();
		}
		return con;
	}
}