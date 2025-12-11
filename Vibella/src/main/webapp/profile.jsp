<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dto.*" %>
<%@ page import="java.util.List"%>
<%@ page import="com.dto.Posts"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Page</title>
<style>
html, body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background-color: rgb(216, 240, 237);
    overflow-x: hidden;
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
padding:4px;
background-color:rgba(255, 255, 255, 0.7);
border-radius:20%;
text-decoration:none;
color:black;
transition:transform 0.2s ease-in-out,background-color 0.2s ease-in-out;
border:2px solid black;
}
.head a:hover{
background-color:rgba(17, 93, 96, 0.87);
transform:scale(1.7);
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
margin-right:100px;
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

/* ---- PROFILE HEADER ---- */
.profile-header {
    position: relative;
    height: 50vh;

    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction: column;
    color:white;
    text-align:center;
}

.profile-header h1{
    font-size: 50px;
    margin: 10px 0;
    text-shadow: 2px 2px 5px black;
}

.profile-header p{
    font-size: 20px;
    text-shadow: 1px 1px 3px black;
}

/* ---- CONTENT CARDS ---- */
.parent{
padding:20px;
display:flex;
flex-direction:row;
flex-wrap:wrap;
justify-content:center;
}
.card{
position:relative;
overflow:hidden;
padding:2px;
margin:20px;
height:350px;
width:250px;
border:2px solid rgb(17, 93, 96, 1); 
box-shadow:2px 2px 5px black;
border-radius:20px 10px;
transition:0.3s ease-in-out;

}

.tittle,.des{
position:relative;
display:block;
width:100%;
color:rgb(17, 93, 96, 1);
text-shadow:2px 2px 5px black;
text-align:center;
margin:0;
padding:2px;
z-index:999;
margin-top:200px;
background-color:rgba(1, 0, 8, 0.6);
}
.tittle{
transition:0.5s ease;
}
.bg{
position:absolute;
width:100%;
height:100%;
top:0;
left:0;
object-fit:cover;
}
.card-content{
padding:2px;
height:100%;
display:flex;
flex-direction:column;
justify-content:space-between;
}
.des{
magin:5px;
padding:2px;
background-color:rgba(1, 0, 8, 0.6);
text-shadow:2px 2px 2px black;
opacity:0;
transition:0.5s ease;
}
.card:hover{
transform:scale(1.1);
}
.card:hover .tittle{
background-color:transparent;
margin-top:0;
}
.card:hover .des{
opacity:1;
}
.card:hover .bnt{
opacity:1;
}
.bnt{

gap:10px;
opacity:0;
display:flex;
justufy-content:center;
align-items:center;
position:absolute;
bottom:100px;
left:70%;
height:70px;
width:400px;
transform:translateX(-50%);
transition:0.3s;
margin-left:30px;
padding:10px;

}
#edit{
background-color:blue;
transition:0.2s ease;
color:white;
text-shadow:2px 2px 5px black;
box-shadow:2px 2px 5px black;
border:2px solid black;
border-radius:10px;
}
#edit:hover{
background-image:linear-gradient(rgba(6, 5, 52, 1),rgba(54, 22, 80, 1),rgba(54, 22, 80, 1));
transform:scale(1.1);
}
#delete{
background-color:red;
transition:0.2s ease;
color:white;
text-shadow:2px 2px 5px black;
box-shadow:2px 2px 5px black;
border:2px solid black;
border-radius:10px;
}
#delete:hover{
background-image:linear-gradient(rgba(70, 7, 11, 1),rgba(183, 0, 13, 1),rgba(54, 22, 80, 1));
transform:scale(1.1);
}
#lo{
marging-top:100px;
color:black;
background-color:rgba(255, 255, 255, 0.7);
box-shadow:2px 2px 5px black;
height:40px;
width:70px;
border-radius:12px; 
border:2px solid black;
transition:0.2s ease;
}
#lo:hover{
border:2px 2px solid white;
transform:scale(1.1);
background-color:red;
color:white;
}

</style>
</head>
<%
User loggedInUser = (User) session.getAttribute("user");
if(loggedInUser == null){
	request.setAttribute("relog", "Login to check the profile");
  RequestDispatcher rd=request.getRequestDispatcher("Login.jsp");
  rd.forward(request,response);
    return;
}
%>
<%
User currentUser = (User) request.getAttribute("currentUser");
User profileUser = (User) request.getAttribute("profileUser");
List<Posts> posts = (List<Posts>) request.getAttribute("list");
%>

<!-- ====================== NAVBAR ====================== -->
<div class="nav">
    <img id="logo" src="https://img.freepik.com/free-vector/bird-colorful-gradient-design-vector_343694-2506.jpg?w=740&q=80">
    <div class="nav-right">

        <ul class="head">
            <li><a href="Home.jsp" class="active">Home</a></li>
            <li><a href="Form.jsp">Create</a></li>

            <li>
                <p style="display:inline;font-size:25px;color:white;text-shadow:2px 2px 5px black">Search:</p>
                <form action="searchMyPosts" method="get" style="display:inline;">
                    <input class="search" type="text" name="query" placeholder="Search your posts">
                </form>
            </li>
        </ul>

        <% if (loggedInUser != null) { %>
        <form action="logout" method="post">
            <button id="lo" type="submit">LOGOUT</button>
        </form>
        <% } %>

        <!-- NAV DP = LOGGED-IN USER -->
        <a><img class="dp" src="<%=loggedInUser.getDp()%>"></a> 
    </div>
</div>


<!-- ====================== PROFILE HEADER (shows profileUser) ====================== -->
<div class="profile-header" 
style="background: linear-gradient(rgba(17,93,96,0.7), rgba(17,93,96,0.7)), 
url('<%=profileUser.getDp()%>') center/cover no-repeat;">
    
    <h1><%=profileUser.getName()%></h1>

    <!-- SHOW Change DP ONLY IF VIEWING OWN PROFILE -->
    <% if (profileUser.getId() == loggedInUser.getId()) { %>

    <button onclick="up()" type="button" 
        style="padding:10px 20px; font-size:16px; border:none; border-radius:8px; background-color:rgba(17,93,96,0.9); color:white; cursor:pointer; box-shadow:2px 2px 5px black;">
        Change DP
    </button>

    <!-- Upload Form (only visible for own profile) -->
    <form action="changedp" method="post" enctype="multipart/form-data">
        <div id="upload" style="
            display:none;
            position:absolute;
            top:50%;
            left:50%;
            transform:translate(-50%, -50%);
            background-color:white;
            padding:30px;
            border-radius:15px;
            box-shadow: 2px 2px 15px rgba(0,0,0,0.7);
            text-align:center;
            z-index:1000;
            width:300px;
        ">
            <h3 style="color:rgb(17,93,96); margin-bottom:15px;">Upload New Profile Picture</h3>
            <input id="upload2" name="upload" type="file" accept="image/*" 
                style="margin-bottom:15px; width:100%;"/>
            <br>
            <img id="uploadimg" src="" style="display:none; width:150px; height:150px; border-radius:50%; margin-bottom:15px; box-shadow:2px 2px 10px black;">
            <br>
            <button type="submit" style="
                padding:10px 20px;
                border:none;
                border-radius:8px;
                background-color:rgb(17,93,96);
                color:white;
                cursor:pointer;
                font-size:16px;
                box-shadow:2px 2px 5px black;
            ">Upload</button>
        </div>
    </form>

    <% } %>

    <p>User Profile</p>
</div>

<!-- ====================== POSTS HEADING ====================== -->
<h1 style="color:rgb(17, 93, 96, 1); padding-left:20px;padding:20px;text-shadow:2px 2px 5px black;background-color:black;margin-top:0;">

<%= (profileUser.getId() == loggedInUser.getId()) 
        ? "Your Posts:" 
        : profileUser.getName() + "'s Posts:" %>

</h1>


<!-- ====================== POSTS ====================== -->
<div class="parent">

<%
if (posts != null) {
    for (Posts p : posts) {
%>

<a style="text-decoration:none;" href="postpage?pid=<%=p.getId()%>">
<div class="card">

    <img class="bg" src="<%=p.getBlog_img()%>">

    <div class="card-content">
        <h1 class="tittle"><%=p.getTitle()%></h1>
        <p class="des"><%=p.getDescription()%></p>

        <!-- SHOW EDIT/DELETE only if loggedInUser is the post owner -->
        <% if (loggedInUser.getId() == p.getUid()) { %>
        <div class="bnt">

            <form action="editPost" method="get" style="display: inline;">
                <input type="hidden" name="pid" value="<%=p.getId()%>">
                <button id="edit">Edit</button>
            </form>

            <form action="deletePost" method="post" style="display: inline;">
                <input type="hidden" name="pid" value="<%=p.getId()%>">
                <button id="delete">Delete</button>
            </form>

        </div>
        <% } %>

    </div>

</div>
</a>

<%
    }
} else {
%>
<h1>No Posts yet</h1>
<%
}
%>

</div>
<script>


function up() {
    document.getElementById('upload').style.display = "block";
}

function setupImagePreview(inputId, imgId) {
    const img = document.getElementById(imgId);
    img.style.display = "none"; // hide initially

    document.getElementById(inputId).addEventListener("change", function(event) {
        const file = event.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                img.src = e.target.result;
                img.style.display = "block";
                img.style.width = "150px"; // optional: set preview size
                img.style.height = "150px";
                img.style.borderRadius = "50%";
                img.style.marginTop = "10px";
            }
            reader.readAsDataURL(file);
        } else {
            img.src = "";
            img.style.display = "none";
        }
    });
}

// Call the function
setupImagePreview('upload2', 'uploadimg');


</script>
</body>
</html>
