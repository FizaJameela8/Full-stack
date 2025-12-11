	<%@ page language="java" contentType="text/html; charset=UTF-8"
	    pageEncoding="UTF-8"%>
	
	<!DOCTYPE html>
	<html>
	<head>
	<meta charset="UTF-8">
	<title>Insert title here</title>
	</head>
	<style>
	body{
	font-family:Rockwell Nova Cond Light;
	background-image:url(https://images.pexels.com/photos/158063/bellingrath-gardens-alabama-landscape-scenic-158063.jpeg);
	background-size:cover;
	background-fit:bottom;
	display:flex;
	justify-content:center;
	align-items:center;
	
	}
	form{
	padding:50px;
	margin-top:8px;
	height:500px;
	width:400px;
	background:rgba(255, 255, 255, 0.15);
	backdrop-filter:blur(10px);
	border-radius:20px;
	box-shadow:0 8px 20px rgba(0, 0, 0, 0.2);
	border: 1px solid rgba(255, 255, 255, 0.25);
	}
	.loghead{
	color:white;
	text-align:center;
	margin-bottom:20px;
	text-shadow:2px 2px 5px black;
	}
	.inbox{
	padding:20px;
	position:relative;
	margin-bottom:40px;
	}
	.inbox input{
	width:90%;
	box-shadow:none;
	border:none;
	background-color:transparent;
	border-bottom:2px solid white;
	outline:none;
	
	}
	.inbox label{
	text-shadow:2px 2px 5px black;
	font-size:20px;
	color:white;
	position:absolute;
	top:0;
	left:0;
	transition:0.3s;
	}
	.inbox input:focus + label,
	.inbox input:not(:placeholder-shown) + label{
	top:-12px;
	font-size:12px;
	 color:#e0e0e0;
	}
	.forgetlink{
    margin:30px;
    text-align:center;
	}
	a{
	color:rgba(0, 158, 226, 1);
    font-size:15px;
	text-decoration:none;
	text-shadow:2px 2px 5px black;
	}
	.submit{
	background-color:rgba(127, 250, 66, 1);
	bottom:0;
	width:100%;
	height:30%;
	padding:10px;
	box-shadow:2px 2px 5px black;
	color:white;
	border:none;
	border:2px solid white;
	transition:0.2s linear;
	}
	.submit:hover{
	transform:scale(1.1);
	}
	.msg{
	margin-top:80px;
	color:white;
	text-shadow:2px 2px 5px black;
	text-align:center;
	}
	#logo{
	margin:20px;
	position:fixed;
	top:0;
	left:0;
	height:80px;
	width:80px;
	border-radius:50%;
	box-shadow:2px 2px 5px black;
	
	}
	</style>
	<body>
	<img id="logo" src="https://img.freepik.com/free-vector/bird-colorful-gradient-design-vector_343694-2506.jpg?semt=ais_hybrid&w=740&q=80">
	
	<form action="login" method="post">
	
	<h1 class="loghead">login</h1>
	
	
	
    <div class="inbox">
	<input  class="name" name="name" type="text" required placeholder="">
	<label>Username</label>
	</div>
	
	 <div class="inbox">
	<input type="password" name="password" class="password" required placeholder="">
	<label>Password</label>
	<div class="forgetlink">	
	
	<div>
	<div class="msg">
	<p>Don't have an account?<a href="Signup.jsp">Sign-up.</a></p>
	</div>
	
	<button class="submit">Submit</button>
	
	<%if(request.getAttribute("error")!=null) {%>
	<h3 style="color:red;">
	<%=request.getAttribute("error") %>
	</h3>
	<%} %>
	
	<%if(request.getAttribute("out")!=null) {%>
	<h3 style="color:red;">
	<%=request.getAttribute("out") %>
	</h3>
	<%} %>
	
	<%if(request.getAttribute("Success")!=null){ %>
	<h3 style="color:green;">
	<%=request.getAttribute("Success") %>
	<%} %>
	
	<%if(request.getAttribute("relog")!=null){ %>
	<h3 style="color:red;">
	<%=request.getAttribute("relog") %>
	<%} %>
	
	</div>
	
	</div>
	
	</form>
	
	</body>
	</html>