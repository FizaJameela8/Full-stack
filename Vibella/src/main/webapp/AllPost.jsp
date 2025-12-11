<%@page import="com.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.dto.Posts"%>
<%@ page import="com.dto.User" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All post</title>
<style>
html, body {
	margin: 0;
	background-color: rgb(216, 240, 237);
	overflow-x: hidden;
}

#logo {
	height: 100px;
	width: 100px;
	border-radius: 50%;
	box-shadow: 2px 2px 5px rgba(17, 93, 96, 0.87);
}

.nav {
	position: relative;
	top: 0;
	left: 0;
	width: 100%;
	background-color: rgba(17, 93, 96, 1);
	padding: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.head {
	padding: 20px;
	display: flex;
	flex-direction: row;
	list-style: none;
	gap: 20px;
}

.head a {
	font-size: 25px;
	padding: 4px;
	background-color: rgba(255, 255, 255, 0.7);
	border-radius: 20%;
	text-decoration: none;
	color: black;
	transition: transform 0.2s ease-in-out, background-color 0.2s
		ease-in-out;
	border: 2px solid black;
}

.head a:hover, .head a.active {
	background-color: rgba(17, 93, 96, 0.87);
	transform: scale(1.7);
	color: white;
	border: 2px solid white;
	box-shadow: 2px 2px 5px rgba(17, 93, 96, 0.87);
}

.search {
	border: 4px solid black;
	outline: none;
	padding: 2px;
	margin-left: 10px;
}

.dp {
	display: inline;
	margin-right: 40px;
	padding: 2px;
	height: 60px;
	width: 60px;
	border: 4px solid black;
	box-shadow: 2px 2px 5px black;
	border-radius: 50%;
	margin-top: -20px;
	transition: 0.2s;
}

.dp:hover {
	transform: scale(1.1);
}

.nav-right {
	display: flex;
	align-items: center;
	gap: 25px;
}

.parent {
    padding: 20px;
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 30px;
}

.card {
	position: relative;
	overflow: hidden;
	padding: 2px;
	margin: 20px;
	height: 350px;
	width: 250px;
	border: 2px solid rgb(17, 93, 96, 1);
	box-shadow: 2px 2px 5px black;
	border-radius: 20px 10px;
	transition: 0.3s ease-in-out;
}

.tittle, .des {
	position: relative;
	display: block;
	width: 100%;
	color: rgb(17, 93, 96, 1);
	text-shadow: 2px 2px 5px black;
	text-align: center;
	margin: 0;
	padding: 2px;
	z-index: 999;
	margin-top: 200px;
	background-color: rgba(1, 0, 8, 0.6);
}

.tittle {
	transition: 0.5s ease;
}

.bg {
	position: absolute;
	width: 100%;
	height: 100%;
	top: 0;
	left: 0;
	object-fit: cover;
}

.card-content {
	padding: 2px;
	height: 100%;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.des {
	magin: 5px;
	padding: 2px;
	background-color: rgba(1, 0, 8, 0.6);
	text-shadow: 2px 2px 2px black;
	opacity: 0;
	transition: 0.5s ease;
}

.card:hover {
	transform: scale(1.1);
}

.card:hover .tittle {
	background-color: transparent;
	margin-top: 0;
}

.card:hover .des {
	opacity: 1;
}

.card:hover .bnt {
	opacity: 1;
}

.bnt {
	gap: 10px;
	opacity: 0;
	display: flex;
	justufy-content: center;
	align-items: center;
	position: absolute;
	bottom: 100px;
	left: 70%;
	height: 70px;
	width: 400px;
	transform: translateX(-50%);
	transition: 0.3s;
	margin-left: 30px;
	padding: 10px;
}

#edit {
	background-color: blue;
	transition: 0.2s ease;
	color: white;
	text-shadow: 2px 2px 5px black;
	box-shadow: 2px 2px 5px black;
	border: 2px solid black;
	border-radius: 10px;
}

#edit:hover {
	background-image: linear-gradient(rgba(6, 5, 52, 1), rgba(54, 22, 80, 1),
		rgba(54, 22, 80, 1));
	transform: scale(1.1);
}

#delete {
	background-color: red;
	transition: 0.2s ease;
	color: white;
	text-shadow: 2px 2px 5px black;
	box-shadow: 2px 2px 5px black;
	border: 2px solid black;
	border-radius: 10px;
}

#delete:hover {
	background-image: linear-gradient(rgba(70, 7, 11, 1),
		rgba(183, 0, 13, 1), rgba(54, 22, 80, 1));
	transform: scale(1.1);
}
</style>
</head>
<body>
<%
User u=(User)session.getAttribute("user");
%>
	<div class="nav">
		<img id="logo"
			src="https://img.freepik.com/free-vector/bird-colorful-gradient-design-vector_343694-2506.jpg?semt=ais_hybrid&w=740&q=80">
		<div class="nav-right">
			<ul class="head">
				<li><a href="Home.jsp" class="active">Home</a></li>
				<li><a href="Form.jsp">Create</a></li>
				<li>
    <form action="searchPost" method="get" style="display:flex; align-items:center;">
        <p style="display:inline; font-size:25px; color:white; text-shadow:2px 2px 5px black">Search:</p>
        <input class="search" type="text" name="query" placeholder="Search posts..." required>
    </form>
</li>
				
			
			</ul>
			<%if(u!=null){ %>
			<a href="profile"><img class="dp"
				src="<%=u.getDp()%>"></a>
		<%} %>
		</div>
	</div>

	<div class="parent">
		<%
		if (request.getAttribute("empty") != null) {
		%>
		<h3 style="color: blue; font-size: 100px;">
			<%=request.getAttribute("empty")%>
		</h3>
		<%
		}
		%>
		<%
		List<Posts> postlist = (List<Posts>) request.getAttribute("list");
		User currentUser = (User) request.getAttribute("currentUser");
		if (postlist != null && !postlist.isEmpty()) {
			for (Posts p : postlist) {
		%>
		
		
	<a style="text-decoration:none;" href="postpage?pid=<%=p.getId()%>">
	<div class="card">
		<img class="bg" src="<%=p.getBlog_img()%>">
			<div class="card-content">
				<div>
					<h1 class="tittle"><%=p.getTitle()%></h1>
				</div>
				<div>
					<div>
						<p class="des"><%=p.getDescription()%>
						</p>

						<div class="bnt">
							<%
							if (currentUser != null && currentUser.getId() == p.getUid()) {
							%>
							<form action="editPost" method="get" style="display: inline;">
								<input type="hidden" name="pid" value="<%=p.getId()%>">
								<button id="edit">Edit</button>
							</form>

							<form action="deletePost" method="post" style="display: inline;">
								<input type="hidden" name="pid" value="<%=p.getId()%>">
								<button id="delete">Delete</button>
							</form>
							<%
							}
							%>
						</div>
					</div>
				</div>
			</div>
		</div>
	<%
	}
	}
	%>
	</a>
	</div>

</body>
</html>