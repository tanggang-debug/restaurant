<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>

<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
	<base href="<%=basePath%>"/>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>group_13 - 添加购物车成功</title>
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
			.success-animation {
				animation: success-pulse 2s ease-in-out;
			}
			@keyframes success-pulse {
				0% { transform: scale(0.8); opacity: 0; }
				50% { transform: scale(1.1); }
				100% { transform: scale(1); opacity: 1; }
			}
			.cart-item {
				@apply flex items-center p-4 border-b border-gray-100 last:border-b-0;
			}
			.cart-item-img {
				@apply w-16 h-16 rounded-lg object-cover mr-4;
			}
			.cart-item-details {
				@apply flex-1;
			}
			.cart-item-name {
				@apply font-medium text-gray-800;
			}
			.cart-item-price {
				@apply text-gray-600;
			}
			.cart-item-quantity {
				@apply text-gray-500 text-sm;
			}
		}
	</style>

	<style>
		body {
			font-family: 'Inter', sans-serif;
		}

		.nav-link {
			@apply relative text-gray-700 hover:text-primary transition-colors duration-300 after:absolute after:bottom-0 after:left-0 after:h-0.5 after:w-0 after:bg-primary after:transition-all after:duration-300 hover:after:w-full;
		}

		.btn-primary {
			@apply bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-0.5;
		}

		.btn-secondary {
			@apply bg-gray-200 hover:bg-gray-300 text-dark font-medium py-3 px-6 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
		}

		.btn-cart {
			@apply bg-cart hover:bg-cart/90 text-white font-medium py-3 px-6 rounded-lg shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-0.5;
		}

		.success-icon {
			@apply text-success text-6xl md:text-8xl mb-6;
		}

		.success-card {
			@apply bg-white rounded-2xl shadow-xl p-8 md:p-12 max-w-3xl mx-auto transition-all duration-500 hover:shadow-2xl;
		}

		.cart-summary {
			@apply mt-8 p-6 bg-gray-50 rounded-xl;
		}
	</style>
</head>
<body class="bg-neutral min-h-screen font-inter">
<!-- 导航栏 -->
<header class="sticky top-0 z-50 bg-white shadow-md transition-all duration-300">
	<div class="container mx-auto px-4 py-3 flex justify-between items-center">
		<a href="qiantai/index.jsp" class="flex items-center space-x-2">
			<img src="qiantai/images/logo.png" alt="group_13 Logo" class="h-10 w-auto">
			<span class="text-xl font-bold text-primary hidden sm:inline">group_13</span>
		</a>

		<!-- 桌面导航 -->
		<nav class="hidden md:flex items-center space-x-8">
			<a href="qiantai/index.jsp" class="nav-link">首页</a>
			<a href="RestaurantShowAllServlet?flag=servicee" class="nav-link">餐厅</a>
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
	<div id="mobile-menu" class="md:hidden bg-white shadow-lg rounded-b-xl overflow-hidden max-h-0 transition-all duration-300 ease-in-out">
		<div class="container mx-auto px-4 py-3 flex flex-col space-y-4">
			<a href="qiantai/index.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">首页</a>
			<a href="RestaurantShowAllServlet?flag=servicee" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">餐厅</a>
			<a href="qiantai/login.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">登录注册</a>
			<a href="qiantai/contact.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
			<a href="CarServlet?flag=queryCarAll" class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
				<i class="fa fa-shopping-bag"></i>
				<span>购物车 (${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0})</span>
			</a>
		</div>
	</div>
</header>

<!-- 成功消息区域 -->
<section class="py-16 md:py-24">
	<div class="container mx-auto px-4">
		<div class="success-card success-animation">
			<div class="text-center">
				<div class="success-icon">
					<i class="fa fa-check-circle"></i>
				</div>
				<h1 class="text-3xl md:text-4xl font-bold text-dark mb-4">添加购物车成功</h1>
				<p class="text-lg text-gray-600 mb-8 max-w-lg mx-auto">您已成功将商品添加到购物车。</p>

<%--				<!-- 购物车信息详情 -->--%>
<%--				<div class="mb-8 max-w-lg mx-auto">--%>
<%--					<h3 class="text-lg font-semibold text-dark mb-4 pb-2 border-b border-gray-200">购物车内容</h3>--%>

<%--					<div class="bg-white rounded-xl shadow-sm overflow-hidden">--%>
<%--						<!-- 最近添加的商品 -->--%>
<%--						<div class="cart-item">--%>
<%--							<img src="${requestScope.productImage}" alt="${requestScope.productName}" class="cart-item-img">--%>
<%--							<div class="cart-item-details">--%>
<%--								<h4 class="cart-item-name">${requestScope.productName}</h4>--%>
<%--								<p class="cart-item-price">¥${requestScope.productPrice}</p>--%>
<%--								<p class="cart-item-quantity">数量: ${requestScope.quantity}</p>--%>
<%--							</div>--%>
<%--						</div>--%>

<%--						<!-- 购物车摘要 -->--%>
<%--						<div class="cart-summary">--%>
<%--							<div class="flex justify-between mb-2">--%>
<%--								<span class="text-gray-600">小计</span>--%>
<%--								<span class="font-medium">¥${requestScope.subtotal}</span>--%>
<%--							</div>--%>
<%--							<div class="flex justify-between">--%>
<%--								<span class="text-gray-600">商品数量</span>--%>
<%--								<span class="font-medium">${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0} 件</span>--%>
<%--							</div>--%>
<%--						</div>--%>
<%--					</div>--%>
<%--				</div>--%>

				<!-- 操作按钮 -->
				<div class="flex flex-col sm:flex-row justify-center gap-4">
					<a href="CarServlet?flag=queryCarAll" class="btn-cart">
						<i class="fa fa-shopping-bag mr-2"></i> 查看购物车
					</a>
					<a href="RestaurantShowAllServlet?flag=servicee" class="btn-secondary">
						继续购物
					</a>
				</div>
			</div>
		</div>
	</div>
</section>

<!-- 页脚 -->
<footer class="bg-dark text-white pt-12 pb-6">
	<div class="container mx-auto px-4">
		<div class="grid grid-cols-1 md:grid-cols-4 gap-8 mb-8">
			<div>
				<h3 class="text-xl font-bold mb-4">group_13</h3>
				<p class="text-gray-400 mb-4">提供高品质的餐饮服务和舒适的用餐环境，让您的每一次光临都成为难忘的体验。</p>
				<div class="flex space-x-4">
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-facebook"></i>
					</a>
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-google-plus"></i>
					</a>
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-linkedin"></i>
					</a>
					<a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
						<i class="fa fa-twitter"></i>
					</a>
				</div>
			</div>

			<div>
				<h3 class="text-lg font-semibold mb-4">快速链接</h3>
				<ul class="space-y-2">
					<li><a href="qiantai/index.jsp" class="text-gray-400 hover:text-white transition-colors duration-300">首页</a></li>
					<li><a href="RestaurantShowAllServlet?flag=servicee" class="text-gray-400 hover:text-white transition-colors duration-300">餐厅</a></li>
					<li><a href="qiantai/login.jsp" class="text-gray-400 hover:text-white transition-colors duration-300">登录注册</a></li>
					<li><a href="qiantai/contact.jsp" class="text-gray-400 hover:text-white transition-colors duration-300">联系我们</a></li>
				</ul>
			</div>

			<div>
				<h3 class="text-lg font-semibold mb-4">联系我们</h3>
				<ul class="space-y-2">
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
				<h3 class="text-lg font-semibold mb-4">营业时间</h3>
				<ul class="space-y-2">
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

		<div class="border-t border-gray-800 pt-6 text-center text-gray-500 text-sm">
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
	const header = document.querySelector('header');
	let lastScrollTop = 0;

	window.addEventListener('scroll', () => {
		const scrollTop = window.pageYOffset || document.documentElement.scrollTop;

		if (scrollTop > 50) {
			header.classList.add('py-2');
			header.classList.add('shadow-lg');
		} else {
			header.classList.remove('py-2');
			header.classList.remove('shadow-lg');
		}

		lastScrollTop = scrollTop;
	});

	// 添加自动跳转功能（可选）
	setTimeout(() => {
		// 取消下面注释以启用自动跳转
		// window.location.href = "CarServlet?flag=queryCarAll";
	}, 5000); // 5秒后自动跳转到购物车页面
</script>
</body>
</html>
