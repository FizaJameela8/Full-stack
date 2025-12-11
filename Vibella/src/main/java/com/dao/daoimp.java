package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.connector.Connector;
import com.dto.Posts;
import com.dto.User;
import com.mysql.cj.protocol.Resultset;

public class daoimp implements daointer{

	Connection con=null;
	public daoimp() {
	 this.con= Connector.reqcon();
	 if(con!=null) {
		 System.out.println("Connction successfull!!");
	 }else {
		 System.out.println("Connection failed!!!");
	 }
	 
		
	}
	@Override
	public boolean adduser(User u) {
		int i=0;
		PreparedStatement ps=null;
		String defaultDP = "img/profile.jpg";
		String query="INSERT INTO users(name,password,dp) values(?,?,?);";
		try {
		ps=con.prepareStatement(query);
		ps.setString(1,u.getName());
		ps.setString(2, u.getPassword());
		ps.setString(3, defaultDP);
		i=ps.executeUpdate();
		}catch(SQLException e) {
			
		}
	return i>0;
	}
	@Override
	public User get(String name, String pass) {
	  PreparedStatement ps=null;
	  User u=null;
		String query="select * from users where name=? AND password=?";
		try {
			ps=con.prepareStatement(query);
			ps.setString(1, name);
			ps.setString(2, pass);
			
			ResultSet res=ps.executeQuery();
			if(res.next()) {
				 u=new User();
				u.setId(res.getInt("id"));
				u.setName(res.getString("name"));
				u.setPassword(res.getString("password"));
				u.setDp(res.getString("dp"));
			}
		}catch(SQLException e){
			e.printStackTrace();
		}
	  
		
		return u;
	}
	
	@Override
    public boolean updateDP(String username, String dpPath) {
        int i = 0;
        String query = "UPDATE users SET dp=? WHERE name=?";
        try {
         
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, dpPath); // relative path
            ps.setString(2, username);
            i = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return i > 0;
    }
	@Override
	public boolean addpost(Posts p) {
	    int saved = 0;

	    String query = "INSERT INTO POSTS (uid, title, description, content, blog_img, post_img, post_img2, video) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	    try (PreparedStatement ps = con.prepareStatement(query)) {

	        ps.setInt(1, p.getUid());
	        ps.setString(2, p.getTitle());
	        ps.setString(3, p.getDescription());
	        ps.setString(4, p.getContent());
	        ps.setString(5, p.getBlog_img());
	        ps.setString(6, p.getPost_img());
	        ps.setString(7, p.getPost_img2());
	        ps.setString(8, p.getVideo());

	       saved=ps.executeUpdate();
	   
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return saved>0;
	}
	@Override
	public List<Posts> getallposts() {
		List<Posts> postlist=new ArrayList<>();
		PreparedStatement ps=null;
		String query="Select * from posts order by pid desc";
		
		
		try{
			ps=con.prepareStatement(query);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				Posts p=new Posts();
				p.setId(rs.getInt("pid"));
				p.setTitle(rs.getString("title"));
				p.setDescription(rs.getString("description"));
				p.setBlog_img(rs.getString("blog_img"));
				p.setPost_img(rs.getString("post_img"));
				p.setPost_img2(rs.getString("post_img2"));
				p.setContent(rs.getString("content"));
				p.setUid(rs.getInt("uid"));
				p.setVideo(rs.getString("video"));
				postlist.add(p);
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		
		return postlist;
	}
	@Override
	public List<Posts> getpostbyid(int uid) {
		List<Posts> post=new ArrayList<>();
		PreparedStatement ps=null;
		String query="Select * from Posts where uid=?";
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, uid);
			ResultSet rs=ps.executeQuery();
			while(rs.next()){
				Posts p=new Posts();
				p.setId(rs.getInt("pid"));
				p.setTitle(rs.getString("title"));
				p.setDescription(rs.getString("description"));
				p.setBlog_img(rs.getString("blog_img"));
				p.setPost_img(rs.getString("post_img"));
				p.setPost_img2(rs.getString("post_img2"));
				p.setContent(rs.getString("content"));
				p.setUid(rs.getInt("uid"));
				p.setVideo(rs.getString("video"));
				post.add(p);
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		
		return post;
	}

	@Override
	public List<Posts> searchPosts(String keyword) {
	    List<Posts> list = new ArrayList<>();
	    // Join posts with users to search by username as well
	    String sql = "SELECT p.* FROM posts p " +
	                 "JOIN users u ON p.uid = u.id " +
	                 "WHERE p.title LIKE ? OR p.description LIKE ? OR u.name LIKE ? " +
	                 "ORDER BY p.pid DESC";

	    try (PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setString(1, "%" + keyword + "%");
	        ps.setString(2, "%" + keyword + "%");
	        ps.setString(3, "%" + keyword + "%");

	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Posts p = new Posts();
	            p.setId(rs.getInt("pid"));
	            p.setTitle(rs.getString("title"));
	            p.setDescription(rs.getString("description"));
	            p.setBlog_img(rs.getString("blog_img"));
	            p.setPost_img(rs.getString("post_img"));
	            p.setPost_img2(rs.getString("post_img2"));
	            p.setContent(rs.getString("content"));
	            p.setUid(rs.getInt("uid"));
	            p.setVideo(rs.getString("video"));
	            p.setCreated_at(rs.getTimestamp("created_at"));
	            list.add(p);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}

	public List<Posts> searchPostsOfUser(int uid, String query) {
	    List<Posts> list = new ArrayList<>();
	    String sql = "SELECT * FROM posts WHERE uid=? AND title LIKE ?";

	    try (
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, uid);
	        ps.setString(2, "%" + query + "%");

	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            Posts p = new Posts();
	            p.setId(rs.getInt("pid"));
	            p.setTitle(rs.getString("title"));
	            p.setDescription(rs.getString("description"));
	            p.setBlog_img(rs.getString("blog_img"));
	            list.add(p);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	@Override
	public Posts postbyid(int pid) {
		 String sql = "SELECT * FROM posts WHERE pid=?";
		 Posts p = new Posts();

		    try (
		         PreparedStatement ps = con.prepareStatement(sql)) {

		        ps.setInt(1,pid);
		       

		        ResultSet rs = ps.executeQuery();
		        while (rs.next()) {
		            p.setId(rs.getInt("pid"));
					p.setTitle(rs.getString("title"));
					p.setDescription(rs.getString("description"));
					p.setBlog_img(rs.getString("blog_img"));
					p.setPost_img(rs.getString("post_img"));
					p.setPost_img2(rs.getString("post_img2"));
					p.setContent(rs.getString("content"));
					p.setUid(rs.getInt("uid"));
					p.setVideo(rs.getString("video"));
					p.setCreated_at(rs.getTimestamp("created_at"));
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		return p;
	}
	@Override
	public User getUserById(int uid) {
	    User user = null;
	    String sql = "SELECT * FROM users WHERE id = ?";

	    try (PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setInt(1, uid);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            user = new User();
	            user.setId(rs.getInt("id"));
	            user.setName(rs.getString("name"));
	            user.setDp(rs.getString("dp")); // profile picture
	        
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return user;
	}

	// Delete a post
	public boolean deletePost(int pid) {
	    boolean deleted = false;
	    String sql = "DELETE FROM posts WHERE pid=?";
	    try (PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setInt(1, pid);
	        int i = ps.executeUpdate();
	        deleted = i > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return deleted;
	}

	public boolean updatePost(Posts p) {
	    boolean f = false;
	    try {
	        String sql = "UPDATE posts SET title=?, description=?, content=?, blog_img=?, post_img=?, post_img2=?, video=? WHERE pid=?";

	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setString(1, p.getTitle());
	        ps.setString(2, p.getDescription());
	        ps.setString(3, p.getContent());
	        ps.setString(4, p.getBlog_img());
	        ps.setString(5, p.getPost_img());
	        ps.setString(6, p.getPost_img2());
	        ps.setString(7, p.getVideo());
	        ps.setInt(8, p.getId()); // pid

	        int i = ps.executeUpdate();
	        f = (i == 1);
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return f;
	}


}
