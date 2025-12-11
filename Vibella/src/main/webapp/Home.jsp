<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dto.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
body{
margin:0;
height:auto;
background-color:rgba(130, 234, 130, 0.47);
overflow-x:hidden;
}
#logo{
height:100px;
width:100px;
border-radius:50%;
box-shadow:2px 2px 5px rgba(17, 93, 96, 0.87);
}
.dp{
display:inline;
margin-right:40px;
padding:2px;
height:60px;
width:60px;
border:4px solid black;
box-shadow:2px 2px 5px black;
border-radius:50%;
margin-top:-20px;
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

.nav{
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    background-color:rgba(17, 93, 96, 1);
    padding:10px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    z-index: 9999; 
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
.head a:hover,.head a.active{
background-color:rgba(17, 93, 96, 0.87);
transform:scale(1.7);
color:white;
border:2px solid white;
box-shadow:2px 2px 5px rgba(17, 93, 96, 0.87);
}
.parallax{
background-image:url('https://greggvanourek.com/wp-content/uploads/2023/08/Nature-path-by-water-trees-and-mountains-AdobeStock_291242770-scaled.jpeg');
background-size:cover;
top:0;
left:0;
color:white;
font-weight:700;
position:relative;
display:flex;
text-shadow:2px 2px 5px green;
align-items:center;
justify-content:center;
height:80vh;
padding-top:140px;
}


#Title{
position:absolute;
font-size:100px;
z-index:999;
}
.nextblock{
height:auto;
background-color:rgba(17, 93, 96, 1);
}
.parallax img{
position:absolute;
pointer-events:none;

}

#f1{
    width:450px;
    height:auto;
    left:0;
    z-index: 10;  
    position:absolute;
    
}
#f2{
    width:450px;
    height:auto;
    right:0;     /* ✔ correct for mirror movement */
    position:absolute;
    z-index:10;
}
#f1,#f2{
top:45%;
padding-top:70px;
 transition:transform 2s linear;
}



/* ===== NEXT SECTION ===== */
.nextblock{
    padding:20px;
    background-color: rgba(17, 93, 96, 0.87);
    color:white;
}
.content-block{
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 40px;
    margin-bottom: 60px;
    padding:20px;
}
.content-block img:hover{
transform:scale(1.1);
}
.content-block img{
    width: 45%;
    border-radius:10px;
    box-shadow: 2px 2px 10px rgba(0,0,0,0.5);
    box-shadow:2px 2px 5px white;
    transition:transform .9s ease-in-out;
}
.content-block .text{
    width: 45%;
    font-size: 18px;
    
}
.text h2 {
  text-shadow: 2px 2px 8px rgba(255, 215, 0, 0.8);
}

.content-block.reverse{
    flex-direction: row-reverse;
}

/* ===== FOOTER ===== */
footer{
    background-color: #0d3838;
    color:white;
    text-align: center;
    padding: 40px 20px;
}
#ll,#lr{
padding-top:80px;
width:450px;
top:0;
position:absolute;
z-index:10;
transition:transform 0.2s linear;
}
#ll{
left:0;
}
#lr{
right:0;
transform:scaleX(-1);
}
#lo{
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
<body>
<% 
  User u = (User)session.getAttribute("user") ; 
%>
<div class="nav">
    <img id="logo" src="https://img.freepik.com/free-vector/bird-colorful-gradient-design-vector_343694-2506.jpg?semt=ais_hybrid&w=740&q=80">
     
    <div class="nav-right">
        <ul class="head">
            <li><a href="#" class="active">Home</a></li>
            <li><a href="#next">About us</a></li>
          <%if(u==null){ %>
            <li><a href="Signup.jsp">Log/Reg</a></li>
          <%} %>
            <li><a href="Form.jsp">Create</a></li>
            <li><a href="allpost">View</a></li>
           <%if(u!=null){ %>
             <form action="logout" method="post">
              <button id="lo"  type="submit">LOGOUT</button>
             </form>
      <%} %>

        </ul>
<%if(u!=null){ %>
       <a href="profile">
          <img class="dp" src="<%= u.getDp() %>">
       </a> 
<%} %>

    </div>
</div>


<section class="parallax">
<img  id="ll" src="img/ll.png">
<img  id="lr" src="img/ll.png">
<img  id="f1" src="img/fen.png">
<img  id="f2" src="img/fen.png">
<h1 id="Title">Vibella Blogs</h1>



</section>

<section id="next" class="nextblock">


<%if(u!=null){ %>
  <h1>Welcome <%=u.getName() %></h1>
<%} %>

<h1 style="color:white;text-align:center;text-shadow:2px 2px 5px white;text-decoration:underline;margin-bottom:50px;">ABOUT US</h1>
    <!-- Block 1: Left Image, Right Text -->
    <div class="content-block">
        <div class="text">
            <h2>Discover Nature</h2>
            <p>Explore the beauty of untouched landscapes and hidden trails. Vibella Blogs brings you closer to nature with stories, tips, and breathtaking photography that inspires adventure and serenity.</p>
        </div>
         <img id="i1" src="https://natureinmind.ie/wp-content/uploads/2016/12/16-12-23-Wildflowers-600x400.jpg">
    </div>

    <!-- Block 2: Left Text, Right Image -->
    <div class="content-block reverse">
        <div class="text">
            <h2>Culinary Adventures</h2>
            <p>Join us as we dive into global cuisine. From street food to fine dining, Vibella Blogs shares recipes, food stories, and culinary secrets to make your meals exciting and delicious.</p>
        </div>
        <img id="i2" src="https://cdn.abhibus.com/2024/01/Best-Famous-Food-of-Gujarat-696x464.jpg">
    </div>

    <!-- Block 3: Left Image, Right Text -->
    <div class="content-block">
       
        <div class="text">
            <h2>Tech & Innovation</h2>
            <p>Stay ahead with the latest in technology and innovation. Vibella Blogs covers trends, breakthroughs, and insights into how technology shapes our world and future.</p>
        </div>
         <img id="i3" src="https://www.skillstork.org/blog/wp-content/uploads/2022/11/modern-education-Skillstork-1568x882.jpg">
    </div>

    <!-- Block 4: Left Text, Right Image -->
    <div class="content-block reverse">
        <div class="text">
            <h2>Wellness & Lifestyle</h2>
            <p>Discover tips and insights for a balanced life. From mindfulness to fitness, Vibella Blogs shares ways to nurture your body, mind, and soul for a healthier, happier you.</p>
        </div>
        <img id="i4" src="https://img.freepik.com/free-photo/girl-makes-photo-cup-tea-autumn-leaves-autumn-composition_169016-14019.jpg">
    </div>
</section>

<footer>
    <p>&copy; 2025 Vibella Blogs. All rights reserved.</p>
    <p>By Fiza Jameela <p>
</footer>
<script>
let text = document.getElementById('Title');
let f1 = document.getElementById('f1');
let f2 = document.getElementById('f2');
let ll = document.getElementById('ll');
let lr = document.getElementById('lr');
let i1= document.getElementById('i1');
let i2 = document.getElementById('i2');
let i3 = document.getElementById('i3');
let i4 = document.getElementById('i4');
let maxScroll = 400;

// store previous scroll value
let lastScroll = 0;

window.addEventListener('scroll', () => {

    let value = window.scrollY;
   
    // TITLE
    if (value <= maxScroll) {
        text.style.marginTop = value * 1.3 + 'px';
        text.style.display = "block";
    } else {
        text.style.display = "none";
    }

    // Detect scroll direction
    if (value > lastScroll) {
        // scrolling DOWN ➝ move left & right
        f1.style.transform = 'translateX(-150px)';
        f2.style.transform = 'translateX(150px)';
    } else {
        // scrolling UP ➝ go back to original place
        f1.style.transform = 'translateX(0px)';
        f2.style.transform = 'translateX(0px)';
    }

    lastScroll = value;  // update last scroll position
    
    let imgscroll=0;
    if(value>imgscroll){
    	ll.style.transform='translateY(-100px)';
    	lr.style.transform='scaleX(-1) translateY(-100px)';
    }else{
    	 ll.style.transform = 'translateY(0px)';
         lr.style.transform = 'scaleX(-1) translateY(0px)';
    }
 // Intersection Observer for scaling images on visibility
    const images = [i1, i2, i3, i4];

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.transform = "scale(1.1)";
            } else {
                entry.target.style.transform = "scale(1)";
            }
        });
    }, {
        threshold: 0.4   // 40% visibility triggers the scale
    });

    // Attach observer to each image
    images.forEach(img => observer.observe(img));

});


</script>
</body>
</html>