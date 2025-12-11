
<%@page import="com.dto.Posts"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
Posts editPost = (Posts) request.getAttribute("editPost");
boolean editing = (editPost != null);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%=editing ? "Edit Post" : "Create Post"%></title>
<style>
html, body {
	margin: 0;
	overflow-x: hidden;
}

#vi {
	position: fixed;
	top: 0;
	left: 0;
	z-index: -1;
	object-fit: cover;
}

.content {
	margin-top: 20px;
	display: flex;
	justify-content: center;
	align-items: center;
}

form {
	padding: 20px;
	width: 50%;
	background-color: rgba(255, 255, 255, 0.15);
	backdrop-filter: blur(10px);
	border-radius: 10px 20px;
	height: auto;
}

.head {
	position: relative;
	color: white;
	text-align: center;
	text-shadow: 2px 2px 5px black;
	margin-bottom: 50px;
}

.inbox {
	position: relative;
	padding: 15px;
	margin-bottom: 10px;
}

.inbox input {
	outline: none;
	border: none;
	background-color: transparent;
	border-bottom: 2px solid white;
	width: 100%;
}

.inbox label {
	position: absolute;
	margin-left: 20px;
	color: white;
	font-size: 20px;
	text-shadow: 2px 2px 5px black;
	top: 0;
	left: 0;
	transition: 0.3s;
}

.inbox input:focus+label, .inbox input:not(:placeholder-shown)+label {
	top: -12px;
	font-size: 17px;
	color: black;
	text-shadow: 2px 2px 5px white;
}

textarea {
	padding: 10px;
	border: 2px solid black;
	border-radius: 20px;
	display: block;
	height: 100px;
	width: 70%;
}

.long {
	padding: 10px;
}

.Long {
	display: block;
	margin-bottom: 10px;
	color: white;
	font-size: 20px;
	text-shadow: 2px 2px 5px black;
}

.bannerimg {
	position: relative;
	margin: 20px;
}

#bi {
	position: relative;
	height: 200px;
	width: 200px;
	margin-top: 20px;
}

#content {
	position: relative;
	margin-top: 20px;
}

h3 {
	position: relative;
	margin-top: 20px;
	color: black;
	text-shadow: 2px 2px 5px white;
}

hr {
	position: relative;
	margin: 20px;
	background-color: black;
}

.submit {
	background-color: green;
	border: 2px solid white;
	box-shadow: 2px 2px 3px black;
	color: white;
	text-shadow: 2px 2px 5px black;
	border-radius: 20px;
	width: 200px;
	height: 50px;
	font-size: 20px;
	transition: background 0.2s ease-in-out, transform 0.3s ease-in-out;
}

.submit:hover {
	background-image: linear-gradient(green, white);
	transform: scale(1.1);
}

.butt {
	display: flex;
	align-items: center;
	justify-content: center;
	margin-top: 30px;
}

img {
	height: 200px;
	width: 200px;
}
</style>
</head>
<body>

	<%
	if (session == null || session.getAttribute("user") == null) {
		request.setAttribute("out", "Login to create a vlog");
		RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
		rd.forward(request, response);
		return;

	}
	%>
	<video id="vi" muted loop autoplay>
		<source src="video/nature.mp4" type="video/mp4">
	</video>

	<div class="content">

		<form class="createform"
			action="<%=editing ? "updatePost" : "postform"%>" method="post"
			enctype="multipart/form-data">

			<%
			if (editing) {
			%>
			<input type="hidden" name="pid" value="<%=editPost.getId()%>">
			<%
			}
			%>

			<h1 class="head"><%=editing ? "Edit your Post" : "Fill up the details.."%></h1>


			<!-- Title -->
			<div class="inbox">
				<input type="text" name="title"
					value="<%=editing ? editPost.getTitle() : ""%>" required> <label>Title</label>
			</div>


			<!-- Description -->
			<div class="long">
				<label class="Long">Description</label>
				<textarea name="desc"><%=editing ? editPost.getDescription() : ""%></textarea>
			</div>

			<!-- Banner Image -->
			<div class="bannerimg">
				<label class="Long">Banner Image</label> <input type="file"
					name="ban" id="bn1" accept="image/*">
				<!-- Preview existing image -->
				<%
				if (editing && editPost.getBlog_img() != null) {
				%>
				<img id="bi1"
					src="<%=request.getContextPath() + "/" + editPost.getBlog_img()%>"
					style="display: block; width: 200px; height: 200px; margin-top: 10px;">
				<%
				}
				%>
			</div>
			<!-- Content -->
			<div class="long">
				<label class="Long">Content</label> <input type="file" id="cont"
					name="contentfile" accept=".txt">

				<textarea id="content" name="contenttext"><%=editing ? editPost.getContent() : ""%></textarea>
			</div>

			<hr>
			<!-- Image 1 -->
			<div class="bannerimg">
				<label class="Long">Image 1</label> <input type="file" name="img1"
					id="bn2" accept="image/*">
				<%
				if (editing && editPost.getPost_img() != null) {
				%>
				<img id="bi2"
					src="<%=request.getContextPath() + "/" + editPost.getPost_img()%>"
					style="display: block; width: 200px; height: 200px; margin-top: 10px;">
				<%
				}
				%>
			</div>


			<!-- Image 2 -->
			<div class="bannerimg">
				<label class="Long">Image 2</label> <input type="file" name="img2"
					id="bn3" accept="image/*">
				<%
				if (editing && editPost.getPost_img2() != null) {
				%>
				<img id="bi3"
					src="<%=request.getContextPath() + "/" + editPost.getPost_img2()%>"
					style="display: block; width: 200px; height: 200px; margin-top: 10px;">
				<%
				}
				%>
			</div>

			<!-- Video -->
			<div class="bannerimg">
				<label class="Long">Background Video</label> <input type="file"
					name="vi" id="videoInput" accept="video/*">

				<video id="videoPreview" width="300" height="200" controls
					style="<%=editing && editPost.getVideo() != null ? "" : "display:none;"%>">
					<source src="<%=editing ? editPost.getVideo() : ""%>"
						type="video/mp4">
				</video>
			</div>
			

			<div class="butt">
				<button class="submit"><%=editing ? "Update Post" : "Submit"%></button>
				<%
				if (request.getAttribute("fail") != null) {
				%>
				<h3 style="color: red">
					<%=request.getAttribute("fail")%>
				</h3>
				<%
				}
				%>
			</div>
		</form>
	</div>

	<script>
		
			function setupImagePreview(inputId, imgId) {
			    const input = document.getElementById(inputId);
			    const img = document.getElementById(imgId);

			    // Only hide the image if src is empty
			    if (!img.src || img.src.endsWith("/")) {
			        img.style.display = "none";
			    }

			    input.addEventListener("change", function(event) {
			        const file = event.target.files[0];
			        if (file) {
			            const reader = new FileReader();
			            reader.onload = function(e) {
			                img.src = e.target.result;
			                img.style.display = "block";
			            }
			            reader.readAsDataURL(file);
			        }
			    });
			}

			// Setup previews for all images
			setupImagePreview("bn1", "bi1");
			setupImagePreview("bn2", "bi2");
			setupImagePreview("bn3", "bi3");


		document
				.getElementById('cont')
				.addEventListener(
						"change",
						function(event) {
							const file2 = event.target.files[0];
							if (file2) {
								const reader2 = new FileReader();
								reader2.onload = function(e) {
									document.getElementById('content').value = e.target.result;
								}
								reader2.readAsText(file2);
							}
						});

		const videoInput = document.getElementById("videoInput");
		const videoPreview = document.getElementById("videoPreview");

		videoInput.addEventListener("change", function(event) {
			const file = event.target.files[0];
			if (file) {
				const reader = new FileReader();
				reader.onload = function(e) {
					videoPreview.src = e.target.result; // set video src
					videoPreview.style.display = "block"; // show video
				}
				reader.readAsDataURL(file);
			} else {
				videoPreview.src = ""; // clear src
				videoPreview.style.display = "none"; // hide video
			}
		});
	</script>
</body>
</html>