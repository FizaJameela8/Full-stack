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

@WebServlet("/searchPost")
public class search extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String query = req.getParameter("query");

        daointer d = new daoimp();
        List<Posts> results = d.searchPosts(query); // new DAO method

        req.setAttribute("list", results);

        // also send logged user back
        HttpSession session = req.getSession(false);
        User currentUser = (User) session.getAttribute("user");
        req.setAttribute("currentUser", currentUser);

        RequestDispatcher rd = req.getRequestDispatcher("allpost");
        rd.forward(req, resp);
    }
}
