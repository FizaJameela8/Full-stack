package com.servlet;

import java.io.IOException;

import com.dao.daoimp;
import com.dao.daointer;
import com.dto.Posts;
import com.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/postpage")
public class postpage extends HttpServlet {
	@Override
	public void doGet(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException{
 
		HttpSession session=req.getSession(false);
		
		String Pidstr=req.getParameter("pid");
		int Pid=Integer.parseInt(Pidstr);
		
		daointer d=new daoimp();
		Posts p=d.postbyid(Pid);
		
		User postUser = d.getUserById(p.getUid());
		
		req.setAttribute("post", p);
		req.setAttribute("postUser", postUser);
		
		RequestDispatcher rd=req.getRequestDispatcher("postpage.jsp");
		rd.forward(req, resp);
	}
}
