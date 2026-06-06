<%@page import="com.group_13.model.Restaurant"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE HTML>
<html>
<head>
<base href="<%=basePath%>"/>
<title>group_13 a Hotel and Resturant Category Flat Bootstarp Responsive Website Template | Resturant :: group_13</title>
<link href="qiantai/css/bootstrap.css" rel="stylesheet" type="text/css" media="all">
<link href="qiantai/css/style.css" rel="stylesheet" type="text/css" media="all" />
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="group_13 Responsive web template, Bootstrap Web Templates, Flat Web Templates, Andriod Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyErricsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>
<link href='http://fonts.googleapis.com/css?family=Open+Sans:400,300,600,700,800' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Libre+Baskerville:400,700' rel='stylesheet' type='text/css'>
<script src="js/jquery.min.js"></script>
<link rel="stylesheet" href="qiantai/css/flexslider.css" type="text/css" media="screen" />
<!-- <script src="js/simpleCart.min.js"> </script> -->		
<meta charset="UTF-8">
<base href="<%=basePath%>"/>
<title>Insert title here</title>
<style>
	.food_main{
		width: 70%;
		margin-left: 15%;
		height: 600px;
		margin-top: 50px;
	}
	.food_img{
		width: 40%;
		height: 450px;
		float: left;
	}
	.food_right{
		width: 60%;
		height: 450px;
		float: left;
		overflow: hidden;
	}
	.food_name{
		font-weight: bold;
		width: 90%;
		height: 50px;
		line-height: 50px;
		font-size: 30px;
		margin-left: 5%;
		margin-top: 20px;
		float: left;
		border-bottom: 2px solid #66aeff;
	}
	.food_intr{
		width: 90%;
		height: 150px;
		font-size: 18px;
		margin-left: 5%;
		margin-top: 20px;
		float: left;
		z-index: 100;
	}
	.food_price{
		float: left;
		font-size: 20px;
		font-weight: bold;
		color: #ff1d1b;
		width: 95%;
		height: 50px;
		margin-left: 5%;
		margin-top: 10px;
		z-index: -1;
	}
	.food_btn{
		width: 20%;
		height: 50px;
		background-color: #d96b66;
		color: white;
		float: right;
		margin-right: 10%;
		margin-top: 20px;
		border: none;
		border-radius: 10px;
		z-index: -1;
		line-height: 50px;
    	text-align: center;
	}
	.food_btn a{
		color: white;
		text-decoration: none;
	}
</style>
</head>
<body>
<!-- header -->
	<div class="head-top">
			
	</div>
	<div class="header">
		
		<div class="container">
			<div class="logo">
				<a href="qiantai/index.html"><img src="qiantai/images/logo.png" class="img-responsive" alt=""></a>
			</div>
			<div class="header-left">
				<div class="head-nav">
					<span class="menu"> </span>
						<ul>
							<li><a href="qiantai/index.html">首页</a></li>
							<li class="active"><a href="RestaurantShowAllServlet?flag=servicee">餐厅</a></li>
							<li><a href="qiantai/login.jsp">登录注册</a></li>
							<li><a href=" qiantai/contact.html">关于我们</a></li>
								<div class="clearfix"> </div>		
						</ul>
								<!-- script-for-nav -->
							<script>
								$( "span.menu" ).click(function() {
								  $( ".head-nav ul" ).slideToggle(300, function() {
									// Animation complete.
								  });
								});
							</script>
						<!-- script-for-nav --> 
					</div>
					<div class="header-right1">
						<div class="cart box_1">
							<a href="CarServlet?flag=queryCarAll">
								<h3><img src="qiantai/images/bag.png" alt=""></h3>
							</a>	
							<p><a href="javascript:;" class="simpleCart_empty">购物车</a></p>
							<div class="clearfix"> </div>
						</div>
					</div>
					<div class="clearfix"> </div>
				</div>
					<div class="clearfix"> </div>
			</div>
	</div>
<!-- header -->
	<c:forEach items="${list }" var="my" varStatus="vs">
	<div class="food_main">
		<%-- <img src="${my.fimg }" class="food_img"> --%>
		<img src="upload/${my.fimg }"  onerror="this.src='qiantai/images/error.jpeg';this.onerror=null;" class="food_img" alt="">
		<div class="food_right">
			<div class="food_name">
				${my.fname}
			</div>
			<div class="food_intr">
				${my.fintroduce}
			</div>
			<div class="food_price">
				 ￥&nbsp ${my.fprice} 起
			</div>
			<!-- <button class="food_btn" >加入购物车</button> -->
			<span class="food_btn"><a href="CarServlet?flag=addCar&fid=${my.fid }&a=details">加入购物车</a></span>
			<%-- <div >
				<div class="item_add"><span class="item_price"><a href="CarServlet?flag=addCar&fid=${my.fid }">加入购物车</a></span>
			</div> --%>
		</div>	
	</div>

	</c:forEach>
	<c:if test="${success eq '添加成功' }">
		<h1 style="text-align:center">12414</h1>
	</c:if>
	
<!-- footer-->
	<div class="footer">
		<div class="container">
			<div class="footer-left">
				<p>Copyrights © 2022 group_13 All rights reserved | Design by <a href="http://group_13.com/">group_13</a></p>
			</div>
			<div class="footer-right">
				<ul>
					<li><a href="#"><i class="fbk"></i></a></li>
					<li><a href="#"><i class="googpl"></i></a></li>
					<li><a href="#"><i class="link"></i></a></li>
					<li><a href="#"><i class="rss"></i></a></li>
					<li><a href="#"><i class="twt"></i></a></li>
				</ul>
			</div>	
				<div class="clearfix"></div>
		</div>
	</div>
<!-- footer-->	
</body>
</html>
