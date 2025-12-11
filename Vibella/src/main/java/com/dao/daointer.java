package com.dao;

import java.util.List;

import com.dto.Posts;
import com.dto.User;

public interface daointer {
 public boolean adduser(User u);
 public User get(String name,String pass);
 public boolean updateDP(String username, String dpPath);
 public boolean addpost(Posts p);
 public List<Posts> getallposts();
 public List<Posts> getpostbyid(int uid);
 public List<Posts> searchPosts(String keyword);
 public List<Posts> searchPostsOfUser(int uid, String query);
 public Posts postbyid(int pid);
public User getUserById(int uid);
}
