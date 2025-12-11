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

@WebServlet("/allpost")
public class allpost extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User currentuser = null;
        if (session != null) {
            currentuser = (User) session.getAttribute("user");
        }

        // CHECK: did search servlet already send a list?
        List<Posts> postlist = (List<Posts>) req.getAttribute("list");

        daointer d = new daoimp();

        // If no list passed by search => load all posts
        if (postlist == null) {
            postlist = d.getallposts();
        }

        if (postlist != null && !postlist.isEmpty()) {
            req.setAttribute("currentUser", currentuser);
            req.setAttribute("list", postlist);
        } else {
            req.setAttribute("empty", "No posts found");
        }

        RequestDispatcher rd = req.getRequestDispatcher("AllPost.jsp");
        rd.forward(req, resp);
    }
}
