package com.servlet;

import java.io.IOException;

import com.dao.daoimp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deletePost")
public class DeletePostServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException
    , IOException {
        int pid = Integer.parseInt(req.getParameter("pid"));
        daoimp dao = new daoimp();

        if(dao.deletePost(pid)) {
            resp.sendRedirect("allpost");
        } else {
            resp.getWriter().println("Delete failed");
        }
    }
}
