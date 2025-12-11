package com.servlet;

import java.io.File;
import java.io.IOException;

import com.dao.*;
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

@WebServlet("/updatePost")
@MultipartConfig
public class UpdatePostServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            req.setAttribute("out", "Please try to re-login");
            RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
            rd.forward(req, resp);
            return;
        }

        User u = (User) session.getAttribute("user");

        int pid = Integer.parseInt(req.getParameter("pid"));
        String title = req.getParameter("title");
        String desc = req.getParameter("desc");
        String contenttext = req.getParameter("contenttext");

        Part contentfile = req.getPart("contentfile");
        Part ban = req.getPart("ban");
        Part img1 = req.getPart("img1");
        Part img2 = req.getPart("img2");
        Part vi = req.getPart("vi");

        String contentf = savefile(contentfile, "content", req);
        String banner = savefile(ban, "img", req);
        String image = savefile(img1, "img", req);
        String image2 = savefile(img2, "img", req);
        String video = savefile(vi, "video", req);

        Posts p = new Posts();
        p.setId(pid);
        p.setUid(u.getId());
        p.setTitle(title);
        p.setDescription(desc);
        p.setContent(contentf != null ? contentf : contenttext);
        if (banner != null) p.setBlog_img(banner);
        if (image != null) p.setPost_img(image);
        if (image2 != null) p.setPost_img2(image2);
        if (video != null) p.setVideo(video);

        daoimp dao = new daoimp();
        boolean res = dao.updatePost(p);

        if (res) {
            resp.sendRedirect("allpost");
        } else {
            req.setAttribute("fail", "Update failed");
            RequestDispatcher rd = req.getRequestDispatcher("Form.jsp");
            rd.forward(req, resp);
        }
    }

    private String savefile(Part part, String Foldername, HttpServletRequest req)
            throws ServletException, IOException {

        if (part == null || part.getSize() == 0) {
            return null;
        }

        String original = part.getSubmittedFileName().replaceAll("\\s+", "_");
        String filename = System.currentTimeMillis() + "_" + original;

        String Folder = req.getServletContext().getRealPath("") + Foldername + "/";
        File fileFolder = new File(Folder);
        if (!fileFolder.exists()) fileFolder.mkdirs();

        part.write(Folder + filename);
        return Foldername + "/" + filename;
    }
}
