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

@WebServlet("/searchMyPosts")
public class searchmypost extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;

        if (u == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        String query = req.getParameter("query");

        daointer d = new daoimp();
        List<Posts> results = d.searchPostsOfUser(u.getId(), query);

        req.setAttribute("list", results);
        req.setAttribute("query", query);

        // FIX — Direct to JSP, not servlet
        RequestDispatcher rd = req.getRequestDispatcher("profile.jsp");
        rd.forward(req, resp);
    }
}
