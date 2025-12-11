package com.servlet;

import java.io.File;
import java.io.IOException;

import com.dao.daoimp;
import com.dao.daointer;
import com.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/changedp")
@MultipartConfig
public class Changedp extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1️⃣ Get the logged-in user from session
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        User u = (User) session.getAttribute("user");
        String username = u.getName();

        // 2️⃣ Get uploaded file from form
        Part part = req.getPart("upload");  // must match input name
        String fileName = part.getSubmittedFileName();

        // 3️⃣ Save uploaded file in project folder
        String folder = getServletContext().getRealPath("") + "img/";
        File f = new File(folder);
        if (!f.exists()) f.mkdirs();

        String filePath = folder + fileName;
        part.write(filePath);  // save the file

        // 4️⃣ Update database with new DP path
        String dbPath = "img/" + fileName;  // store relative path in DB

        daointer d = new daoimp();
        boolean res = d.updateDP(username, dbPath);

        if (res) {
            // 5️⃣ Update session User object
            u.setDp(dbPath);
            session.setAttribute("user", u);
        }

        // 6️⃣ Redirect back to profile page
        resp.sendRedirect("profile.jsp");
    }
}
