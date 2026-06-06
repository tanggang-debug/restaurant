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
<html lang="zh-CN">
<head>
	<base href="<%=basePath%>"/>
	<title>group_13 - 探索美食的无限可能</title>
	<script src="https://cdn.tailwindcss.com"></script>
	<link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

	<script>
		tailwind.config = {
			theme: {
				extend: {
					colors: {
						primary: '#165DFF',
						secondary: '#0A2463',
						accent: '#3E92CC',
						neutral: '#F5F7FA',
						dark: '#1E293B',
						success: '#10B981',
						cart: '#F97316'
					},
					fontFamily: {
						inter: ['Inter', 'sans-serif'],
					},
				}
			}
		}
	</script>

	<style type="text/tailwindcss">
		@layer utilities {
			.content-auto {
				content-visibility: auto;
			}
			.text-shadow {
				text-shadow: 0 2px 4px rgba(0,0,0,0.1);
			}
			.transition-custom {
				transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
			}
			.nav-link {
				@apply relative text-gray-700 hover:text-primary transition-colors duration-300 after:absolute after:bottom-0 after:left-0 after:h-0.5 after:w-0 after:bg-primary after:transition-all after:duration-300 hover:after:w-full;
			}
			.btn-primary {
				@apply bg-primary hover:bg-primary/90 text-white font-medium py-2 px-6 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.btn-secondary {
				@apply bg-gray-200 hover:bg-gray-300 text-dark font-medium py-2 px-6 rounded-lg shadow-sm hover:shadow-md transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.card-hover {
				@apply transition-all duration-300 hover:shadow-xl hover:-translate-y-1;
			}
		}
	</style>
</head>
<body class="bg-neutral font-inter">
<!-- 导航栏 -->
<header id="navbar" class="sticky top-0 z-50 bg-white/90 backdrop-blur-sm shadow-sm transition-all duration-300 py-3">
	<div class="container mx-auto px-4">
		<div class="flex justify-between items-center">
			<a href="qiantai/index.jsp" class="flex items-center space-x-2">
				<img src="qiantai/images/logo.png" alt="group_13 Logo" class="h-10 w-auto">
				<span class="text-xl font-bold text-primary hidden sm:inline">group_13</span>
			</a>

			<!-- 桌面导航 -->
			<nav class="hidden md:flex items-center space-x-8">
				<a href="UserServlet?flag=goToIndex" class="nav-link">首页</a>
				<a href="RestaurantShowAllServlet?flag=servicee" class="nav-link text-primary">餐厅</a>
				<a href="qiantai/login.jsp" class="nav-link">登录注册</a>
				<a href="qiantai/contact.jsp" class="nav-link">联系我们</a>
				<a href="CarServlet?flag=queryCarAll" class="relative flex items-center space-x-1 text-gray-700 hover:text-primary transition-colors duration-300">
					<i class="fa fa-shopping-bag text-xl"></i>
					<span class="absolute -top-2 -right-2 bg-cart text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">
						${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0}
					</span>
				</a>
			</nav>

			<!-- 移动端菜单按钮 -->
			<button id="mobile-menu-button" class="md:hidden text-gray-700 focus:outline-none">
				<i class="fa fa-bars text-2xl"></i>
			</button>
		</div>

		<!-- 移动端导航菜单 -->
		<div id="mobile-menu" class="md:hidden bg-white shadow-lg rounded-b-xl overflow-hidden max-h-0 transition-all duration-300 ease-in-out mt-2">
			<div class="container mx-auto px-4 py-3 flex flex-col space-y-4">
				<a href="UserServlet?flag=goToIndex" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">首页</a>
				<a href="RestaurantShowAllServlet?flag=servicee" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">餐厅</a>
				<a href="qiantai/login.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">登录注册</a>
				<a href="qiantai/contact.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
				<a href="CarServlet?flag=queryCarAll" class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
					<i class="fa fa-shopping-bag"></i>
					<span>购物车 (${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0})</span>
				</a>
			</div>
		</div>
	</div>
</header>

<!-- 餐厅列表区域 -->
<section class="py-12 bg-gradient-to-br from-primary/5 to-secondary/5">
	<div class="container mx-auto px-4">
		<div class="text-center mb-10">
			<h2 class="text-3xl font-bold text-dark mb-4">探索精选餐厅</h2>
			<p class="text-gray-600 max-w-2xl mx-auto">我们精心挑选了城市中最具特色的餐厅，为您提供难忘的美食体验</p>
		</div>

		<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
			<c:forEach items="${list }" var="me" varStatus="vs">
				<div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
					<div class="relative">
						<a href="RestaurantShowAllServlet?flag=menu&rid=${me.rid }">
							<img src="${me.rimg }" onerror="this.src='qiantai/images/error.jpeg';this.onerror=null;" alt="${me.rname}" class="w-full h-48 object-cover">
						</a>
					</div>
					<div class="p-6">
						<div class="flex justify-between items-center mb-3">
							<h3 class="text-xl font-bold text-dark">${me.rname }</h3>
							<div class="flex items-center">
								<i class="fa fa-star text-yellow-400"></i>
								<span class="ml-1 text-gray-600">4.8</span>
							</div>
						</div>
						<p class="text-gray-600 mb-4 line-clamp-2">${me.rintroduce }</p>
						<div class="flex justify-between items-center">
							<span class="text-gray-500">人均 ¥150</span>
							<a href="RestaurantShowAllServlet?flag=menu&rid=${me.rid }" class="btn-primary">
								进店查看
							</a>
						</div>
					</div>
				</div>
			</c:forEach>
		</div>

		<!-- 分页控件 -->
<%--		<div class="flex justify-center mt-12">--%>
<%--			<nav class="inline-flex rounded-md shadow-sm" aria-label="Pagination">--%>
<%--				<a href="#" class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50">--%>
<%--					<span class="sr-only">上一页</span>--%>
<%--					<i class="fa fa-chevron-left"></i>--%>
<%--				</a>--%>
<%--				<a href="#" class="relative inline-flex items-center px-4 py-2 border border-gray-300 bg-primary text-sm font-medium text-white hover:bg-primary/90">--%>
<%--					1--%>
<%--				</a>--%>
<%--				<a href="#" class="relative inline-flex items-center px-4 py-2 border border-gray-300 bg-white text-sm font-medium text-gray-700 hover:bg-gray-50">--%>
<%--					2--%>
<%--				</a>--%>
<%--				<a href="#" class="relative inline-flex items-center px-4 py-2 border border-gray-300 bg-white text-sm font-medium text-gray-700 hover:bg-gray-50">--%>
<%--					3--%>
<%--				</a>--%>
<%--				<span class="relative inline-flex items-center px-4 py-2 border border-gray-300 bg-white text-sm font-medium text-gray-700">--%>
<%--                        ...--%>
<%--                    </span>--%>
<%--				<a href="#" class="relative inline-flex items-center px-4 py-2 border border-gray-300 bg-white text-sm font-medium text-gray-700 hover:bg-gray-50">--%>
<%--					8--%>
<%--				</a>--%>
<%--				<a href="#" class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50">--%>
<%--					<span class="sr-only">下一页</span>--%>
<%--					<i class="fa fa-chevron-right"></i>--%>
<%--				</a>--%>
<%--			</nav>--%>
<%--		</div>--%>
	</div>
</section>

<!-- 页脚 -->
<footer class="bg-dark text-white pt-16 pb-8">
	<div class="container mx-auto px-4">
		<div class="grid grid-cols-1 md:grid-cols-4 gap-8 mb-12">
			<div>
				<h3 class="text-xl font-bold mb-6">group_13</h3>
				<p class="text-gray-400 mb-6">
					提供高品质的餐饮服务和舒适的用餐环境，让您的每一次光临都成为难忘的体验。
				</p>
				<div class="flex space-x-4">
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-facebook text-xl"></i>
					</a>
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-google-plus text-xl"></i>
					</a>
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-linkedin text-xl"></i>
					</a>
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-twitter text-xl"></i>
					</a>
				</div>
			</div>

			<div>
				<h3 class="text-lg font-semibold mb-6">快速链接</h3>
				<ul class="space-y-4">
					<li><a href="UserServlet?flag=goToIndex" class="footer-link">首页</a></li>
					<li><a href="RestaurantShowAllServlet?flag=servicee" class="footer-link">餐厅</a></li>
					<li><a href="qiantai/login.jsp" class="footer-link">登录注册</a></li>
					<li><a href="qiantai/contact.jsp" class="footer-link">联系我们</a></li>
				</ul>
			</div>

			<div>
				<h3 class="text-lg font-semibold mb-6">联系我们</h3>
				<ul class="space-y-4">
					<li class="flex items-start space-x-3">
						<i class="fa fa-map-marker mt-1 text-gray-400"></i>
						<span class="text-gray-400">北京市朝阳区建国路88号</span>
					</li>
					<li class="flex items-start space-x-3">
						<i class="fa fa-phone mt-1 text-gray-400"></i>
						<span class="text-gray-400">+86 10 8888 8888</span>
					</li>
					<li class="flex items-start space-x-3">
						<i class="fa fa-envelope mt-1 text-gray-400"></i>
						<span class="text-gray-400">info@group_13.com</span>
					</li>
				</ul>
			</div>

			<div>
				<h3 class="text-lg font-semibold mb-6">营业时间</h3>
				<ul class="space-y-4">
					<li class="flex justify-between">
						<span class="text-gray-400">周一至周五</span>
						<span class="text-gray-400">10:00 - 22:00</span>
					</li>
					<li class="flex justify-between">
						<span class="text-gray-400">周六至周日</span>
						<span class="text-gray-400">9:00 - 23:00</span>
					</li>
					<li class="flex justify-between">
						<span class="text-gray-400">节假日</span>
						<span class="text-gray-400">9:00 - 23:00</span>
					</li>
				</ul>
			</div>
		</div>

		<div class="border-t border-gray-800 pt-8 text-center text-gray-500 text-sm">
			<p>© 2025 group_13. 保留所有权利 | 设计由 <a href="http://group_13.com/" class="hover:text-white transition-colors duration-300">group_13</a> 提供</p>
		</div>
	</div>
</footer>

<!-- JavaScript -->
<script>
	// 移动端菜单切换
	const mobileMenuButton = document.getElementById('mobile-menu-button');
	const mobileMenu = document.getElementById('mobile-menu');

	mobileMenuButton.addEventListener('click', () => {
		if (mobileMenu.classList.contains('max-h-0')) {
			mobileMenu.classList.remove('max-h-0');
			mobileMenu.classList.add('max-h-96');
			mobileMenuButton.innerHTML = '<i class="fa fa-times text-2xl"></i>';
		} else {
			mobileMenu.classList.remove('max-h-96');
			mobileMenu.classList.add('max-h-0');
			mobileMenuButton.innerHTML = '<i class="fa fa-bars text-2xl"></i>';
		}
	});

	// 导航栏滚动效果
	const header = document.getElementById('navbar');
	window.addEventListener('scroll', () => {
		if (window.scrollY > 50) {
			header.classList.add('nav-scrolled');
		} else {
			header.classList.remove('nav-scrolled');
		}
	});
</script>
</body>
</html>
