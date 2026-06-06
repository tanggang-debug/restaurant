<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>

<!DOCTYPE html>
<html>
	<head>
	<base href="<%=basePath%>"/>
		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>后台管理系统</title>
		<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
		<link href="houtai/css/css.css" rel="stylesheet" type="text/css" />
		<style type="text/css">
		body {
			margin: 0;
			font-family: 'Segoe UI', Arial, sans-serif;
			background: #f4f6fb;
		}
		
		.sidebar {
			width: 100%;
			background: linear-gradient(135deg, #3a1fd1 0%, #4a6bff 100%);
			color: white;
			border-radius: 0 18px 18px 0;
			box-shadow: 2px 0 12px rgba(74,107,255,0.08);
			padding: 0;
			height: 100vh;
			display: flex;
			flex-direction: column;
		}
		
		.user-info {
			padding: 20px;
			display: flex;
			align-items: center;
			border-bottom: 1px solid rgba(255,255,255,0.1);
			margin-bottom: 0;
		}
		
		.user-avatar {
			width: 40px;
			height: 40px;
			border-radius: 50%;
			margin-right: 15px;
			background: rgba(255,255,255,0.2);
			display: flex;
			align-items: center;
			justify-content: center;
		}
		
		.user-avatar i {
			font-size: 20px;
			color: white;
		}
		
		.user-details {
			flex: 1;
		}
		
		.user-name {
			font-size: 16px;
			font-weight: 500;
			margin-bottom: 5px;
		}
		
		.user-actions a {
			color: rgba(255,255,255,0.8);
			text-decoration: none;
			font-size: 14px;
			transition: color 0.2s;
		}
		
		.user-actions a:hover {
			color: white;
		}
		
		.menu-list {
			flex: 1;
			display: flex;
			flex-direction: column;
			justify-content: space-evenly;
		}
		
		.menu-section {
			flex: 1;
			display: flex;
			flex-direction: column;
			justify-content: center;
			margin-bottom: 0;
		}
		
		.menu-item {
			padding: 12px 20px;
			display: flex;
			align-items: center;
			cursor: pointer;
			transition: all 0.3s;
			border-radius: 0 25px 25px 0;
			margin-right: 20px;
		}
		
		.menu-item:hover {
			background: rgba(255,255,255,0.1);
		}
		
		.menu-item.active {
			background: white;
			color: #3a1fd1;
		}
		
		.menu-item i {
			width: 24px;
			margin-right: 10px;
			text-align: center;
		}
		
		.submenu {
			margin-left: 30px;
			display: none;
		}
		
		.submenu.show {
			display: block;
		}
		
		.submenu-item {
			padding: 10px 20px;
			display: flex;
			align-items: center;
			color: rgba(255,255,255,0.8);
			text-decoration: none;
			transition: all 0.3s;
			border-radius: 0 25px 25px 0;
			margin-right: 20px;
		}
		
		.submenu-item:hover {
			color: white;
			background: rgba(255,255,255,0.1);
		}
		
		.submenu-item i {
			width: 20px;
			margin-right: 10px;
			font-size: 12px;
		}
	</style>
	</head>
	<SCRIPT language=JavaScript>
		function tupian(idt) {
			var nametu = "xiaotu" + idt;
			var tp = document.getElementById(nametu);
			tp.src = "houtai/images/ico05.gif"; //图片ico04为白色的正方形
			for (var i = 1; i < 30; i++) {
				var nametu2 = "xiaotu" + i;
				if (i != idt * 1) {
					var tp2 = document.getElementById('xiaotu' + i);
					if (tp2 != undefined) {
						tp2.src = "houtai/images/ico06.gif";
					} //图片ico06为蓝色的正方形
				}
			}
		}

		function list(idstr) {
			var name1 = "subtree" + idstr;
			var name2 = "img" + idstr;
			var objectobj = document.all(name1);
			var imgobj = document.all(name2);
			//alert(imgobj);
			if (objectobj.style.display == "none") {
				for (i = 1; i < 10; i++) {
					var name3 = "img" + i;
					var name = "subtree" + i;
					var o = document.all(name);
					if (o != undefined) {
						o.style.display = "none";
						var image = document.all(name3);
						//alert(image);
						image.src = "houtai/images/ico04.gif";
					}
				}
				objectobj.style.display = "";
				imgobj.src = "houtai/images/ico03.gif";
			} else {
				objectobj.style.display = "none";
				imgobj.src = "houtai/images/ico04.gif";
			}
		}
	</SCRIPT>

	<body>
		<div class="sidebar">
		<!-- 个人信息 -->
			<div class="user-info">
				<div class="user-avatar">
					<i class="fas fa-user"></i>
				</div>
				<div class="user-details">
					<div class="user-name">您好, ${admin.aname}</div>
					<div class="user-actions">
						<a href="houtai/login.jsp" target="_top"><i class="fas fa-sign-out-alt"></i> 退出</a>
					</div>
				</div>
			</div>

			<div class="menu-list">
			<!-- 管理员功能 -->
			<div class="menu-section">
				<div class="menu-item" onclick="toggleSubmenu('admin-menu')">
					<i class="fas fa-user-shield"></i>
					<span>管理员功能</span>
				</div>
				<div id="admin-menu" class="submenu">
					<a href="houtai/files/adminRegister.jsp" target="mainFrame" class="submenu-item">
						<i class="fas fa-user-plus"></i>
						<span>添加新的管理员</span>
					</a>
				</div>
			</div>

			<!-- 用户功能 -->
			<div class="menu-section">
				<div class="menu-item" onclick="toggleSubmenu('user-menu')">
					<i class="fas fa-users"></i>
					<span>用户功能</span>
				</div>
				<div id="user-menu" class="submenu">
					<a href="UserServlet?flag=queryAll" target="mainFrame" class="submenu-item">
						<i class="fas fa-user-friends"></i>
						<span>获取所有用户</span>
					</a>
				</div>
			</div>

			<!-- 订单功能 -->
			<div class="menu-section">
				<div class="menu-item" onclick="toggleSubmenu('order-menu')">
					<i class="fas fa-shopping-cart"></i>
					<span>订单功能</span>
				</div>
				<div id="order-menu" class="submenu">
					<a href="OrderServlet?flag=queryAllOrder" target="mainFrame" class="submenu-item">
						<i class="fas fa-list"></i>
						<span>获取所有订单</span>
					</a>
				</div>
			</div>

			<!-- 餐厅功能 -->
			<div class="menu-section">
				<div class="menu-item" onclick="toggleSubmenu('restaurant-menu')">
					<i class="fas fa-store"></i>
					<span>餐厅功能</span>
				</div>
				<div id="restaurant-menu" class="submenu">
					<a href="houtai/files/restaurantAdd.jsp" target="mainFrame" class="submenu-item">
						<i class="fas fa-plus-circle"></i>
						<span>添加餐厅</span>
					</a>
					<a href="RestaurantServlet?flag=queryAllRestaurant" target="mainFrame" class="submenu-item">
						<i class="fas fa-search"></i>
						<span>查询餐厅</span>
					</a>
				</div>
			</div>

			<!-- 菜品功能 -->
			<div class="menu-section">
				<div class="menu-item" onclick="toggleSubmenu('food-menu')">
					<i class="fas fa-utensils"></i>
					<span>菜品功能</span>
				</div>
				<div id="food-menu" class="submenu">
					<a href="FoodServlet?flag=preQuery" target="mainFrame" class="submenu-item">
						<i class="fas fa-plus-circle"></i>
						<span>添加菜品</span>
					</a>
					<a href="FoodServlet?flag=queryAllFood" target="mainFrame" class="submenu-item">
						<i class="fas fa-search"></i>
						<span>查询菜品</span>
					</a>
				</div>
			</div>

			<!-- 菜系功能 -->
			<div class="menu-section">
				<div class="menu-item" onclick="toggleSubmenu('cuisine-menu')">
					<i class="fas fa-th-list"></i>
					<span>菜系功能</span>
				</div>
				<div id="cuisine-menu" class="submenu">
					<a href="CuisineServlet?flag=findRestaurant" target="mainFrame" class="submenu-item">
						<i class="fas fa-plus-circle"></i>
						<span>添加菜系</span>
					</a>
					<a href="CuisineServlet?flag=findCuisineByPage" target="mainFrame" class="submenu-item">
						<i class="fas fa-search"></i>
						<span>查询菜系</span>
					</a>
				</div>
			</div>
			</div> <!-- end .menu-list -->
		</div>

		<script>
			function toggleSubmenu(menuId) {
				const submenu = document.getElementById(menuId);
				const allSubmenus = document.querySelectorAll('.submenu');
				const menuItems = document.querySelectorAll('.menu-item');
				
				// 关闭所有子菜单
				allSubmenus.forEach(menu => {
					if(menu.id !== menuId) {
						menu.classList.remove('show');
					}
				});
				
				// 移除所有菜单项的active状态
				menuItems.forEach(item => {
					item.classList.remove('active');
				});
				
				// 切换当前子菜单
				submenu.classList.toggle('show');
				
				// 设置当前菜单项active状态
				if(submenu.classList.contains('show')) {
					submenu.previousElementSibling.classList.add('active');
				}
			}
		</script>
	</body>
</html>