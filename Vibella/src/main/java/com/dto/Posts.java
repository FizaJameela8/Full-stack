package com.dto;

import java.sql.Timestamp;

public class Posts {

    private int id;
    private int uid;   // user id
    private String title;
    private String description;
    private String content;
    private String blog_img;
    private String post_img;
    private String post_img2;
    private String video;
    private Timestamp created_at;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUid() { return uid; }
    public void setUid(int uid) { this.uid = uid; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getBlog_img() { return blog_img; }
    public void setBlog_img(String blog_img) { this.blog_img = blog_img; }

    public String getPost_img() { return post_img; }
    public void setPost_img(String post_img) { this.post_img = post_img; }

    public String getPost_img2() { return post_img2; }
    public void setPost_img2(String post_img2) { this.post_img2 = post_img2; }

    public String getVideo() { return video; }
    public void setVideo(String video) { this.video = video; }

    public Timestamp getCreated_at() { return created_at; }
    public void setCreated_at(Timestamp created_at) { this.created_at = created_at; }
}
