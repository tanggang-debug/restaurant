<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>

<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE HTML>
<html lang="zh-CN">
<head>
	<base href="<%=basePath%>"/>
	<title>group_13 - 登录与注册</title>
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
						warning: '#F97316',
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
				@apply bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.btn-secondary {
				@apply bg-gray-200 hover:bg-gray-300 text-dark font-medium py-3 px-6 rounded-lg shadow-sm hover:shadow-md transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.input-field {
				@apply w-full px-4 py-3 rounded-lg border border-gray-200 focus:border-primary focus:ring-2 focus:ring-primary/20 focus:outline-none transition-all duration-200;
			}
			.card-hover {
				@apply transition-all duration-300 hover:shadow-xl hover:-translate-y-1;
			}
		}
	</style>
</head>
<body class="bg-gradient-to-br from-primary/5 to-secondary/5 min-h-screen font-inter">
<!-- 导航栏 -->
<header id="navbar" class="sticky top-0 z-50 bg-white/90 backdrop-blur-sm shadow-sm transition-all duration-300 py-3">
	<div class="container mx-auto px-4">
		<div class="flex justify-between items-center">
			<a href="UserServlet?flag=goToIndex" class="flex items-center space-x-2">
				<img src="qiantai/images/logo.png" alt="group_13 Logo" class="h-10 w-auto">
				<span class="text-xl font-bold text-primary hidden sm:inline">group_13</span>
			</a>

			<!-- 桌面导航 -->
			<nav class="hidden md:flex items-center space-x-8">
				<a href="UserServlet?flag=goToIndex" class="nav-link">首页</a>
				<a href="RestaurantShowAllServlet?flag=servicee" class="nav-link">餐厅</a>
				<a href="UserServlet?flag=preLogin" class="nav-link text-primary">登录注册</a>
				<a href="qiantai/contact.jsp" class="nav-link">联系我们</a>
				<a href="CarServlet?flag=queryCarAll" class="relative flex items-center space-x-1 text-gray-700 hover:text-primary transition-colors duration-300">
					<i class="fa fa-shopping-bag text-xl"></i>
					<span class="absolute -top-2 -right-2 bg-warning text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">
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
				<a href="UserServlet?flag=preLogin" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">登录注册</a>
				<a href="qiantai/contact.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
				<a href="CarServlet?flag=queryCarAll" class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
					<i class="fa fa-shopping-bag"></i>
					<span>购物车 (${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0})</span>
				</a>
			</div>
		</div>
	</div>
</header>

<!-- 登录注册区域 -->
<section class="py-12 flex-grow flex items-center">
	<div class="container mx-auto px-4">
		<div class="max-w-6xl mx-auto">
			<div class="bg-white rounded-2xl shadow-xl overflow-hidden">
				<div class="grid md:grid-cols-2">
					<!-- 左侧装饰图片 -->
					<div class="hidden md:block relative">
						<img src="https://picsum.photos/id/431/800/1000" alt="美食图片" class="absolute inset-0 w-full h-full object-cover">
						<div class="absolute inset-0 bg-gradient-to-t from-secondary/80 to-primary/50 flex flex-col justify-end p-10 text-white">
							<h2 class="text-4xl font-bold mb-4">开启美食之旅</h2>
							<p class="text-lg mb-6">注册账号，探索城市中最棒的餐厅和美食</p>
							<div class="flex space-x-4">
								<div class="flex items-center">
									<i class="fa fa-check-circle text-xl mr-2"></i>
									<span>精选餐厅</span>
								</div>
								<div class="flex items-center">
									<i class="fa fa-check-circle text-xl mr-2"></i>
									<span>快捷订餐</span>
								</div>
							</div>
							<div class="flex space-x-4 mt-2">
								<div class="flex items-center">
									<i class="fa fa-check-circle text-xl mr-2"></i>
									<span>会员优惠</span>
								</div>
								<div class="flex items-center">
									<i class="fa fa-check-circle text-xl mr-2"></i>
									<span>美食推荐</span>
								</div>
							</div>
						</div>
					</div>

					<!-- 右侧登录注册表单 -->
					<div class="p-8 md:p-12 flex flex-col justify-center">
						<div class="flex justify-between items-center mb-8">
							<h2 class="text-3xl font-bold text-dark">欢迎回来</h2>
							<div class="flex space-x-2">
<%--								<a href="#" class="text-sm text-primary hover:underline">中文</a>--%>
<%--								<span class="text-sm text-gray-400">|</span>--%>
<%--								<a href="#" class="text-sm text-gray-500 hover:text-primary hover:underline">English</a>--%>
							</div>
						</div>

						<div class="flex space-x-4 mb-8">
							<a href="UserServlet?flag=preLogin" class="flex-1 text-center py-3 font-medium text-primary border-b-2 border-primary">登录</a>
<%--							<a href="#register" class="flex-1 text-center py-3 font-medium text-gray-500 border-b-2 border-transparent hover:text-primary transition-colors duration-200">注册</a>--%>
						</div>

						<!-- 登录表单 -->
						<form id="login" class="space-y-6" action="UserServlet?flag=login" method="post">
							<div>
								<label for="username" class="block text-sm font-medium text-gray-700 mb-1">用户名</label>
								<div class="relative">
									<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
										<i class="fa fa-user text-gray-400"></i>
									</div>
									<input type="text" id="username" name="account" class="input-field pl-10" placeholder="请输入用户名" required>
								</div>
							</div>

							<div>
								<label for="password" class="block text-sm font-medium text-gray-700 mb-1">密码</label>
								<div class="relative">
									<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
										<i class="fa fa-lock text-gray-400"></i>
									</div>
									<input type="password" id="password" name="pwd" class="input-field pl-10" placeholder="请输入密码" required>
								</div>
							</div>

							<div class="flex items-center justify-between">
								<div class="flex items-center">
									<input type="checkbox" id="remember" class="h-4 w-4 text-primary focus:ring-primary border-gray-300 rounded" required>
									<label for="remember" class="ml-2 block text-sm text-gray-700">记住我</label>
								</div>
<%--								<a href="#" class="text-sm text-primary hover:underline">忘记密码?</a>--%>
							</div>

							<button type="submit" class="btn-primary w-full flex items-center justify-center">
								<i class="fa fa-sign-in mr-2"></i> 登录
							</button>

							<div class="relative">
								<div class="absolute inset-0 flex items-center">
									<div class="w-full border-t border-gray-200"></div>
								</div>
								<div class="relative flex justify-center text-sm">
									<span class="px-2 bg-white text-gray-500">或者使用以下方式登录</span>
								</div>
							</div>

							<div class="grid grid-cols-3 gap-4">
								<button type="button" class="flex items-center justify-center py-3 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors duration-200">
									<i class="fa fa-weixin text-green-500 text-xl"></i>
								</button>
								<button type="button" class="flex items-center justify-center py-3 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors duration-200">
									<i class="fa fa-qq text-blue-400 text-xl"></i>
								</button>
								<button type="button" class="flex items-center justify-center py-3 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors duration-200">
									<i class="fa fa-weibo text-red-500 text-xl"></i>
								</button>
							</div>

							<p class="text-center text-sm text-gray-600">
								还没有账号? <a href="UserServlet?flag=preAdd" class="text-primary hover:underline">立即注册</a>
							</p>
						</form>
					</div>
				</div>
			</div>
		</div>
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
					<li><a href="UserServlet?flag=preLogin" class="footer-link">登录注册</a></li>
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
