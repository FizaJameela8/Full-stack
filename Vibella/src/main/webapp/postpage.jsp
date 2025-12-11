<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dto.User" %>
<%@ page import="com.dto.Posts" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Blog Page</title>

<style>
html, body {
    margin: 0;
    padding: 0;
    overflow-x: hidden;
    font-family: Arial, sans-serif;
}

/* ---- NAVBAR ---- */
#logo{
    height:100px;
    width:100px;
    border-radius:50%;
    box-shadow:2px 2px 5px rgba(17, 93, 96, 0.87);
}
.nav{
    width: 100%;
    background-color:rgba(17, 93, 96, 1);
    padding:10px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}
.head{
    padding:20px;
    display:flex;
    flex-direction:row;
    list-style:none;
    gap:20px;
}
.head a{
    font-size:25px;
    padding:4px 10px;
    background-color:rgba(255, 255, 255, 0.7);
    border-radius:20%;
    text-decoration:none;
    color:black;
    transition:0.2s ease-in-out;
    border:2px solid black;
}
.head a:hover,.head a.active{
    background-color:rgba(17, 93, 96, 0.87);
    transform:scale(1.2);
    color:white;
    border:2px solid white;
    box-shadow:2px 2px 5px rgba(17, 93, 96, 0.87);
}
.search{
    border:4px solid black;
    outline:none;
    padding:2px;
}
.dp{
    height:60px;
    width:60px;
    border:4px solid black;
    box-shadow:2px 2px 5px black;
    border-radius:50%;
    transition:0.2s;
}
.dp:hover{
    transform:scale(1.1);
}
.nav-right{
    display: flex;
    align-items: center;
    gap: 25px;
}

/* ---- VIDEO BACKGROUND ---- */
.video-container{
    position: relative;
    width: 100%;
    height: 60vh;
    overflow: hidden;
}
.video-container video{
    position: absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    filter: brightness(60%);
}

/* ---- TITLE OVER VIDEO ---- */
.blog-header{
    position:absolute;
    top:35%;
    left:50%;
    transform:translate(-50%, -50%);
    color:white;
    text-align:center;
    text-shadow:2px 2px 5px black;
}
.blog-header h1{
    font-size:50px;
    margin:0;
}
.blog-header p{
    font-size:20px;
    margin:10px;
}

/* ---- SECTION STYLES ---- */
.section{
    display:flex;
    align-items:center;
    justify-content:space-between;
    padding:60px;
    gap:40px;
}
.section img{
    width:45%;
    min-width:300px;
    border-radius:20px;
    box-shadow:2px 2px 10px black;
}
.section .text{
    width:55%;
    font-size:22px;
    line-height:1.6;
    font-weight:bold;
    color:rgba(17, 93, 96, 1);
    text-shadow:1px 1px 2px rgba(0,0,0,0.3);
}

/* ---- REVERSE SECTION ---- */
.reverse{
    flex-direction:row-reverse;
}

/* ---- RESPONSIVE ---- */
@media(max-width:900px){
    .section, .reverse{
        flex-direction:column;
        text-align:center;
    }
    .section img{
        width:90%;
    }
    .section .text{
        width:90%;
    }
    .blog-header h1{
        font-size:35px;
    }
}
.section .text {
    white-space: pre-line;
}

</style>

</head>
<body>
<% User u = (User) request.getAttribute("profileUser"); %>

<!-- ====================== NAVBAR ====================== -->
<div class="nav">
    <img id="logo" src="https://img.freepik.com/free-vector/bird-colorful-gradient-design-vector_343694-2506.jpg?semt=ais_hybrid&w=740&q=80">
    <div class="nav-right">
        <ul class="head">
            <li><a href="Home.jsp" class="active">Home</a></li>
            <li><a href="Form.jsp">Create</a></li>
            
        </ul>
        <%if(u!=null){ %>
        <a href="profile.jsp">
            <img style="margin-right:20px;" class="dp" src="https://images.unsplash.com/photo-1603023436454-c91a5d12b580?w=500&auto=format&fit=crop&q=60">
        </a> 
        <%} %>
    </div>
</div>

<!-- ====================== VIDEO + TITLE ====================== -->
<%
Posts p=(Posts)request.getAttribute("post");
User pu=(User)request.getAttribute("postUser");
%>
<div class="video-container">
    <video autoplay loop muted>
        <source src="<%=p.getVideo()%>" type="video/mp4">
    </video>

    <div class="blog-header">
        <h1><%=p.getTitle() %></h1>
        <%
    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MMM dd, yyyy hh:mm a");
    String formattedDate = sdf.format(p.getCreated_at());
%>
<p>Posted on: <%= formattedDate %></p>
        <div>
        <p>By:
          <a href="profile?uid=<%=pu.getId()%>"><%=pu.getName() %></a>
        <p>
        <a href="profile?uid=<%=pu.getId()%>">
        <img src="<%=pu.getDp() %>" style="height:100px;width:100px;border-radius:100%;">
        </a>
        </div>
    </div>
</div>

<!-- ====================== SECTION 1 ====================== -->
<div class="section">
    <div class="text">
      <%=p.getContent().replaceAll("\n","<br>")%>
    </div>

    <img src="<%=p.getPost_img()%>">
</div>

<!-- ====================== SECTION 2 (REVERSE) ====================== -->
<div class="section reverse">
     <img src="<%=p.getPost_img2()%>">
</div>

</body>
</html>
