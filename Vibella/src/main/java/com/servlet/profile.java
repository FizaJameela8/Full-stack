package com.servlet;

import java.util.List;
import java.io.File;
import java.io.IOException;

import com.dao.daoimp;
import com.dao.daointer;
import com.dto.Posts;
import com.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/profile")
@MultipartConfig
public class profile extends HttpServlet {
    @Override
    public void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        daointer d = new daoimp();
        HttpSession session = req.getSession(false);
        User currentuser = null;
        if (session != null) {
            currentuser = (User) session.getAttribute("user");
        }

        // 1. Check if a uid parameter is passed (from clicking on someone else's DP)
        String uidParam = req.getParameter("uid");
        User profileUser = null;

        if (uidParam != null) {
            int uid = Integer.parseInt(uidParam);
            profileUser = d.getUserById(uid); // fetch that user's info
        } else {
            // default to logged-in user
           
            profileUser = (User) session.getAttribute("user");
        }

        if (profileUser != null) {
            List<Posts> posts = d.getpostbyid(profileUser.getId()); // fetch their posts
            req.setAttribute("list", posts);
            req.setAttribute("currentUser", currentuser);
            req.setAttribute("profileUser", profileUser);
            RequestDispatcher rd = req.getRequestDispatcher("profile.jsp");
            rd.forward(req, resp);
        } else {
            resp.sendRedirect("Home.jsp"); // fallback if no user found
        }
    }
}
