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
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class Login extends HttpServlet{
	@Override
	public void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
		
		HttpSession session =req.getSession(true);
		String name=req.getParameter("name");
		String pass=req.getParameter("password");
		
		daointer d=new daoimp();
		User u = d.get(name, pass);
		
		if(u!=null) {
			session.setAttribute("user", u);
		    resp.sendRedirect("home");
		}
		else {
			req.setAttribute("error", "Invalid Credencials");
			RequestDispatcher rd =req.getRequestDispatcher("Login.jsp");
			rd.forward(req, resp);
		}
	}
	
	@Override 
	public void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
		HttpSession session =req.getSession(false);
		if(session!=null && session.getAttribute("user")!=null) {
			resp.sendRedirect("home");
		}
		else {
			  req.getRequestDispatcher("login.jsp").forward(req, resp);
		}
	}

}
