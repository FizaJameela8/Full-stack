package com.servlet;

import java.io.IOException;

import com.dao.daoimp;
import com.dao.daointer;
import com.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/signin")
public class signup extends HttpServlet{

	@Override
	public  void doPost(HttpServletRequest req,HttpServletResponse resq)throws ServletException,IOException{
		User u=new User();
		daointer d=new daoimp();
		String name=req.getParameter("name");
		String password=req.getParameter("password");
		String conpass=req.getParameter("confirmpassword");
		if(password.equals(conpass)) {
			u.setName(name);
			u.setPassword(conpass);
			boolean res=d.adduser(u);
			if(res){
				req.setAttribute("Success","User has Been added!!");
				RequestDispatcher rd=req.getRequestDispatcher("Login.jsp");
				rd.forward(req, resq);
			}else {
				req.setAttribute("Failed","Failed to save the data try with a different name");
				RequestDispatcher rd=req.getRequestDispatcher("Signup.jsp");
				rd.forward(req, resq);
			}
			
		}
		else {
			req.setAttribute("mismatch","Mismatch password");
			RequestDispatcher rd=req.getRequestDispatcher("Signup.jsp");
			rd.forward(req, resq);
		}
	}
}
