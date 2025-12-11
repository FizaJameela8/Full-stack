package com.servlet;

import java.io.IOException;
import java.net.http.HttpResponse;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/home")
public class home extends HttpServlet {
	@Override
	public void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{

		HttpSession session = req.getSession(false);

		if (session == null && session.getAttribute("user") == null) {
			 if (session == null || session.getAttribute("user") == null) {
		            resp.sendRedirect("Login.jsp");
		            return;
		        }
		} 
		req.getRequestDispatcher("Home.jsp").forward(req, resp);

	}

}
