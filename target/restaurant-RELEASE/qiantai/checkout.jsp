<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE HTML>
<html lang="zh-CN">
<head>
	<base href="<%=basePath%>"/>
	<title>group_13 - 购物车</title>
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
						error: '#EF4444',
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
			.btn-danger {
				@apply bg-error hover:bg-error/90 text-white font-medium py-2 px-4 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.input-field {
				@apply w-full px-4 py-3 rounded-lg border border-gray-200 focus:border-primary focus:ring-2 focus:ring-primary/20 focus:outline-none transition-all duration-200;
			}
			.card-hover {
				@apply transition-all duration-300 hover:shadow-xl hover:-translate-y-1;
			}
			.cart-item-row {
				@apply grid grid-cols-1 md:grid-cols-12 gap-4 p-4 border-b border-gray-100 last:border-0;
			}
		}
	</style>
</head>
<body class="bg-gradient-to-br from-primary/5 to-secondary/5 min-h-screen font-inter">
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
				<a href="qiantai/index.jsp" class="nav-link">首页</a>
				<a href="RestaurantShowAllServlet?flag=servicee" class="nav-link">餐厅</a>
				<a href="UserServlet?flag=preLogin" class="nav-link">登录注册</a>
				<a href="qiantai/contact.jsp" class="nav-link">联系我们</a>
				<a href="CarServlet?flag=queryCarAll" class="relative flex items-center space-x-1 text-primary font-medium transition-colors duration-300">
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
				<a href="qiantai/index.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">首页</a>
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

<!-- 购物车区域 -->
<section class="py-12 flex-grow">
	<div class="container mx-auto px-4">
		<div class="max-w-6xl mx-auto">
			<div class="bg-white rounded-2xl shadow-xl overflow-hidden">
				<div class="p-6 md:p-8">
					<div class="flex justify-between items-center mb-8">
						<h2 class="text-3xl font-bold text-dark">我的购物车</h2>
						<a href="UserServlet?flag=goToIndex" class="text-primary hover:underline flex items-center">
							<i class="fa fa-arrow-left mr-2"></i> 继续购物
						</a>
					</div>

					<!-- 购物车为空 -->
					<c:if test="${empty ucList }">
						<div class="flex flex-col items-center justify-center py-16">
							<div class="w-24 h-24 rounded-full bg-neutral flex items-center justify-center mb-6">
								<i class="fa fa-shopping-bag text-gray-400 text-4xl"></i>
							</div>
							<h3 class="text-2xl font-semibold text-gray-800 mb-2">购物车是空的</h3>
							<p class="text-gray-500 mb-6">看起来您还没有添加任何商品到购物车</p>
							<a href="qiantai/index.jsp" class="btn-primary flex items-center">
								<i class="fa fa-arrow-left mr-2"></i> 立即购物
							</a>
						</div>
					</c:if>

					<!-- 购物车有商品 -->
					<c:if test="${not empty ucList }">
						<div class="space-y-6">
							<!-- 商品列表 -->
							<div class="bg-neutral rounded-xl overflow-hidden">
								<div class="hidden md:grid md:grid-cols-12 md:gap-4 md:p-4 border-b border-gray-200">
									<div class="md:col-span-6 font-medium text-gray-700">商品信息</div>
									<div class="md:col-span-2 font-medium text-gray-700">单价</div>
									<div class="md:col-span-2 font-medium text-gray-700">数量</div>
									<div class="md:col-span-2 font-medium text-gray-700 text-right">小计</div>
								</div>

								<c:forEach items="${ucList }" var="uc" varStatus="vs">
									<div class="cart-item-row">
										<div class="md:col-span-6 flex items-center">
											<form action="" method="post" class="mr-4" id="fom">
												<button type="button" onclick="deleteCar(${uc.id})" class="btn-danger">
													<i class="fa fa-trash-o"></i>
												</button>
											</form>
											<img src="${uc.fimg }" onerror="this.src='qiantai/images/error.jpeg';this.onerror=null;" alt="${uc.fname}" class="w-20 h-20 object-cover rounded-lg mr-4">
											<div>
												<h3 class="font-semibold text-lg">${uc.fname}</h3>
												<p class="text-gray-500 text-sm">${uc.cname}</p>
											</div>
										</div>
										<div class="md:col-span-2 flex items-center">
											<span class="font-medium">¥${uc.fprice}</span>
										</div>
										<div class="md:col-span-2 flex items-center">
											<span class="font-medium">${uc.fnum}</span>
										</div>
										<div class="md:col-span-2 flex items-center justify-end">
											<span class="font-semibold text-lg text-primary">¥<span class="total">${uc.total}</span></span>
										</div>
										<div class="hidden">
											<span class="fid">${uc.fid}</span>
										</div>
									</div>
								</c:forEach>
							</div>

							<!-- 订单摘要 -->
							<div class="bg-neutral rounded-xl p-6">
								<h3 class="text-xl font-semibold mb-4">订单摘要</h3>
								<div class="space-y-3 mb-6">
									<div class="flex justify-between">
										<span class="text-gray-600">商品总价</span>
										<span>¥<span id="ototal">0</span></span>
									</div>
									<div class="flex justify-between">
										<span class="text-gray-600">配送费</span>
										<span class="text-success">免费</span>
									</div>
									<div class="border-t border-gray-200 pt-3 flex justify-between">
										<span class="font-semibold">订单总价</span>
										<span class="font-bold text-lg text-primary">¥<span id="final-total">0</span></span>
									</div>
								</div>

								<form action="" method="post" id="fom1">
									<button type="button" onclick="addOrder()" class="btn-primary w-full flex items-center justify-center">
										<i class="fa fa-check-circle mr-2"></i> 立即结算
									</button>
								</form>
							</div>
						</div>
					</c:if>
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
					<li><a href="qiantai/index.jsp" class="footer-link">首页</a></li>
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

	// 删除购物车项
	function deleteCar(id) {
		if (confirm('确定要删除此商品吗？')) {
			const fom = document.getElementById("fom");
			fom.action = "CarServlet?flag=deleteCarByID&id=" + id;
			fom.submit();
		}
	}

	// 计算总价
	var count = 0;
	var onum = 0;
	var arrFid = [];

	window.onload = function() {
		// 计算总价
		var tList = document.querySelectorAll(".total");
		var ototal = document.getElementById("ototal");
		var finalTotal = document.getElementById("final-total");
		var total = 0;

		for(var i = 0; i < tList.length; i++) {
			var a = parseFloat(tList[i].innerHTML);
			total += a;
		}

		ototal.innerText = total.toFixed(2);
		finalTotal.innerText = total.toFixed(2);
		count = total; // 菜品总价
		onum = tList.length; // 菜品总数量

		// 收集商品ID
		var fidList = document.querySelectorAll(".fid");
		for(var j = 0; j < fidList.length; j++) {
			arrFid.push(fidList[j].innerText);
		}
	};

	// 提交订单
	function addOrder() {
		console.log("onum=" + onum);
		console.log("count=" + count);

		var fom1 = document.getElementById("fom1");
		fom1.action = "CarServlet?flag=addOrder&onum=" + onum + "&ototal=" + count + "&arrFid=" + arrFid;
		fom1.submit();
	}
</script>
</body>
</html>
