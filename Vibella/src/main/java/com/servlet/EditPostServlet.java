package com.servlet;

import java.util.List;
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


@WebServlet("/editPost")
public class EditPostServlet extends HttpServlet {

   
    	@Override
        protected void doGet(HttpServletRequest req, HttpServletResponse resp)
                throws ServletException, IOException {

            int pid = Integer.parseInt(req.getParameter("pid"));

            daointer d = new daoimp();
            Posts editPost = d.postbyid(pid);   // YOU MUST HAVE THIS METHOD

            req.setAttribute("editPost", editPost);
            RequestDispatcher rd = req.getRequestDispatcher("Form.jsp");
            rd.forward(req, resp);
        }
}

