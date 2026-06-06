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
	<title>group_13 - 高品质餐饮服务</title>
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
				@apply bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.btn-secondary {
				@apply bg-gray-200 hover:bg-gray-300 text-dark font-medium py-3 px-6 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.btn-accent {
				@apply bg-accent hover:bg-accent/90 text-white font-medium py-3 px-6 rounded-lg shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-0.5;
			}
			.card-hover {
				@apply transition-all duration-300 hover:shadow-xl hover:-translate-y-1;
			}
			.banner-gradient {
				@apply bg-gradient-to-r from-secondary/80 to-primary/80;
			}
		}
	</style>

	<style>
		body {
			font-family: 'Inter', sans-serif;
		}

		.hero-banner {
			background-image: url('https://picsum.photos/id/42/1600/800');
			background-size: cover;
			background-position: center;
		}

		.nav-scrolled {
			@apply bg-white shadow-lg py-2;
		}

		.feature-card {
			@apply bg-white rounded-xl shadow-md p-6 card-hover;
		}

		.menu-item {
			@apply bg-white rounded-xl shadow-md overflow-hidden card-hover;
		}

		.menu-item img {
			@apply w-full h-48 object-cover;
		}

		.booking-form input, .booking-form select {
			@apply w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary;
		}

		.scroll-indicator {
			@apply absolute bottom-8 left-1/2 transform -translate-x-1/2 text-white animate-bounce;
		}

		.footer-link {
			@apply text-gray-400 hover:text-white transition-colors duration-300;
		}
	</style>
</head>
<body class="bg-neutral min-h-screen font-inter">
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
				<a href="UserServlet?flag=preLogin" class="nav-link">登录注册</a>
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
				<a href="UserServlet?flag=preLogin" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">登录注册</a>
				<a href="contact.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
				<a href="CarServlet?flag=queryCarAll" class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
					<i class="fa fa-shopping-bag"></i>
					<span>购物车 (${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0})</span>
				</a>
			</div>
		</div>
	</div>
</header>

<!-- 英雄区域 -->
<section class="hero-banner relative h-[80vh] flex items-center">
	<div class="absolute inset-0 banner-gradient"></div>
	<div class="container mx-auto px-4 relative z-10">
		<div class="max-w-2xl text-white">
			<h1 class="text-[clamp(2.5rem,5vw,4rem)] font-bold leading-tight text-shadow mb-6">
				探索美食的无限可能
			</h1>
			<p class="text-[clamp(1rem,2vw,1.25rem)] mb-8 text-white/90">
				group_13为您提供来自世界各地的美食体验，从传统佳肴到创新料理，满足您的味蕾享受。
			</p>
			<div class="flex flex-col sm:flex-row gap-4">
				<a href="RestaurantShowAllServlet?flag=servicee" class="btn-primary">
					浏览餐厅
				</a>
				<a href="#booking" class="btn-secondary">
					立即预订
				</a>
			</div>
		</div>
	</div>
	<div class="scroll-indicator">
		<i class="fa fa-angle-down text-3xl"></i>
	</div>
</section>

<!-- 搜索和预订区域 -->
<section id="booking" class="py-16 bg-white">
	<div class="container mx-auto px-4">
		<div class="max-w-4xl mx-auto bg-white rounded-2xl shadow-xl p-8 md:p-12 -mt-24 relative z-20">
			<h2 class="text-3xl font-bold text-center mb-8">查找您喜爱的餐厅</h2>
			<form action="RestaurantShowAllServlet?flag=select" method="post" class="booking-form">
				<div class="grid grid-cols-1 md:grid-cols-4 gap-6">
					<div class="col-span-3">
						<label class="block text-gray-700 mb-2">餐厅名称</label>
						<input type="text" name="search" placeholder="输入餐厅名称..." class="w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary">
					</div>
					<div class="flex items-end">
						<button type="submit" class="btn-primary w-full">
							<i class="fa fa-search mr-2"></i> 查找餐厅
						</button>
					</div>
				</div>
			</form>
		</div>
	</div>
</section>

<!-- 今日推荐 -->
<section class="py-16 bg-neutral">
	<div class="container mx-auto px-4">
		<div class="text-center mb-12">
			<h2 class="text-3xl font-bold mb-4">今日推荐</h2>
			<p class="text-gray-600 max-w-2xl mx-auto">精选当季最新鲜的食材，由我们的星级厨师精心制作，为您带来独特的味觉享受。</p>
		</div>

		<div class="grid grid-cols-1 md:grid-cols-3 gap-8">
			<!-- 推荐菜品1 -->
			<div class="menu-item">
				<img src="https://picsum.photos/id/292/600/400" alt="香煎三文鱼">
				<div class="p-6">
					<h3 class="text-xl font-bold mb-2">香煎三文鱼</h3>
					<p class="text-gray-600 mb-4">选用优质挪威三文鱼，配以特制酱汁和新鲜蔬菜，口感丰富，健康美味。</p>
					<div class="flex justify-between items-center">
						<span class="text-xl font-bold text-primary">¥88.00</span>
<%--						<button class="btn-accent text-sm py-2 px-4">--%>
<%--							<i class="fa fa-shopping-cart mr-1"></i> 加入购物车--%>
<%--						</button>--%>
					</div>
				</div>
			</div>

			<!-- 推荐菜品2 -->
			<div class="menu-item">
				<img src="https://picsum.photos/id/431/600/400" alt="意式蘑菇披萨">
				<div class="p-6">
					<h3 class="text-xl font-bold mb-2">意式蘑菇披萨</h3>
					<p class="text-gray-600 mb-4">传统意式薄饼，配以新鲜蘑菇、马苏里拉奶酪和罗勒叶，烤制出完美口感。</p>
					<div class="flex justify-between items-center">
						<span class="text-xl font-bold text-primary">¥68.00</span>
<%--						<button class="btn-accent text-sm py-2 px-4">--%>
<%--							<i class="fa fa-shopping-cart mr-1"></i> 加入购物车--%>
<%--						</button>--%>
					</div>
				</div>
			</div>

			<!-- 推荐菜品3 -->
			<div class="menu-item">
				<img src="https://picsum.photos/id/312/600/400" alt="法式巧克力蛋糕">
				<div class="p-6">
					<h3 class="text-xl font-bold mb-2">法式巧克力蛋糕</h3>
					<p class="text-gray-600 mb-4">浓郁的巧克力风味，配以新鲜草莓和香草冰淇淋，为您的餐后带来完美的甜蜜享受。</p>
					<div class="flex justify-between items-center">
						<span class="text-xl font-bold text-primary">¥45.00</span>
<%--						<button class="btn-accent text-sm py-2 px-4">--%>
<%--							<i class="fa fa-shopping-cart mr-1"></i> 加入购物车--%>
<%--						</button>--%>
					</div>
				</div>
			</div>
		</div>

		<div class="text-center mt-12">
			<a href="RestaurantShowAllServlet?flag=servicee" class="btn-primary inline-flex items-center">
				查看更多菜品 <i class="fa fa-arrow-right ml-2"></i>
			</a>
		</div>
	</div>
</section>

<!-- 我们的特色 -->
<section class="py-16 bg-white">
	<div class="container mx-auto px-4">
		<div class="text-center mb-12">
			<h2 class="text-3xl font-bold mb-4">我们的特色</h2>
			<p class="text-gray-600 max-w-2xl mx-auto">group_13致力于为您提供最优质的餐饮体验，从食材选择到烹饪工艺，每一个环节都精益求精。</p>
		</div>

		<div class="grid grid-cols-1 md:grid-cols-3 gap-8">
			<!-- 特色1 -->
			<div class="feature-card text-center">
				<div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-6">
					<i class="fa fa-cutlery text-primary text-2xl"></i>
				</div>
				<h3 class="text-xl font-bold mb-4">顶级厨师</h3>
				<p class="text-gray-600">
					我们的厨师团队均拥有国际认证和多年从业经验，擅长各类菜系的制作，为您带来正宗的美食体验。
				</p>
			</div>

			<!-- 特色2 -->
			<div class="feature-card text-center">
				<div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-6">
					<i class="fa fa-leaf text-primary text-2xl"></i>
				</div>
				<h3 class="text-xl font-bold mb-4">新鲜食材</h3>
				<p class="text-gray-600">
					每日从全球各地精选最新鲜的食材，确保每一道菜品的品质和口感都达到最高标准。
				</p>
			</div>

			<!-- 特色3 -->
			<div class="feature-card text-center">
				<div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-6">
					<i class="fa fa-star text-primary text-2xl"></i>
				</div>
				<h3 class="text-xl font-bold mb-4">优质服务</h3>
				<p class="text-gray-600">
					我们的服务团队经过专业培训，致力于为您提供温馨、周到的用餐体验，让您宾至如归。
				</p>
			</div>
		</div>
	</div>
</section>

<!-- 热门餐厅 -->
<section class="py-16 bg-neutral">
	<div class="container mx-auto px-4">
		<div class="text-center mb-12">
			<h2 class="text-3xl font-bold mb-4">热门餐厅</h2>
			<p class="text-gray-600 max-w-2xl mx-auto">探索我们精选的热门餐厅，每一家都有其独特的风格和特色菜品，满足您的不同需求。</p>
		</div>

		<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
			<!-- 餐厅1 -->
			<div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
				<img src="https://picsum.photos/id/287/600/400" alt="蓝调西餐厅" class="w-full h-48 object-cover">
				<div class="p-6">
					<div class="flex justify-between items-center mb-2">
						<h3 class="text-xl font-bold">蓝调西餐厅</h3>
						<div class="flex items-center">
							<i class="fa fa-star text-yellow-400"></i>
							<span class="ml-1">4.8</span>
						</div>
					</div>
					<p class="text-gray-600 mb-4">正宗意大利风味，环境优雅，适合约会和家庭聚餐。</p>
					<div class="flex justify-between items-center">
						<span class="text-gray-500">人均 ¥150</span>
<%--						<a href="#" class="text-primary hover:text-primary/80 font-medium">查看详情</a>--%>
					</div>
				</div>
			</div>

			<!-- 餐厅2 -->
			<div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
				<img src="https://picsum.photos/id/431/600/400" alt="川味居" class="w-full h-48 object-cover">
				<div class="p-6">
					<div class="flex justify-between items-center mb-2">
						<h3 class="text-xl font-bold">川味居</h3>
						<div class="flex items-center">
							<i class="fa fa-star text-yellow-400"></i>
							<span class="ml-1">4.7</span>
						</div>
					</div>
					<p class="text-gray-600 mb-4">地道川菜，麻辣鲜香，满足您的味蕾刺激需求。</p>
					<div class="flex justify-between items-center">
						<span class="text-gray-500">人均 ¥120</span>
<%--						<a href="#" class="text-primary hover:text-primary/80 font-medium">查看详情</a>--%>
					</div>
				</div>
			</div>

			<!-- 餐厅3 -->
			<div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
				<img src="https://picsum.photos/id/493/600/400" alt="日料馆" class="w-full h-48 object-cover">
				<div class="p-6">
					<div class="flex justify-between items-center mb-2">
						<h3 class="text-xl font-bold">日料馆</h3>
						<div class="flex items-center">
							<i class="fa fa-star text-yellow-400"></i>
							<span class="ml-1">4.9</span>
						</div>
					</div>
					<p class="text-gray-600 mb-4">新鲜的海鲜和精致的料理，展现日本美食的精髓。</p>
					<div class="flex justify-between items-center">
						<span class="text-gray-500">人均 ¥200</span>
<%--						<a href="#" class="text-primary hover:text-primary/80 font-medium">查看详情</a>--%>
					</div>
				</div>
			</div>

			<!-- 餐厅4 -->
			<div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
				<img src="https://picsum.photos/id/488/600/400" alt="粤菜馆" class="w-full h-48 object-cover">
				<div class="p-6">
					<div class="flex justify-between items-center mb-2">
						<h3 class="text-xl font-bold">粤菜馆</h3>
						<div class="flex items-center">
							<i class="fa fa-star text-yellow-400"></i>
							<span class="ml-1">4.6</span>
						</div>
					</div>
					<p class="text-gray-600 mb-4">精致粤菜，讲究食材本味，适合商务宴请和家庭聚餐。</p>
					<div class="flex justify-between items-center">
						<span class="text-gray-500">人均 ¥180</span>
<%--						<a href="#" class="text-primary hover:text-primary/80 font-medium">查看详情</a>--%>
					</div>
				</div>
			</div>
		</div>

		<div class="text-center mt-12">
			<a href="RestaurantShowAllServlet?flag=servicee" class="btn-primary inline-flex items-center">
				查看全部餐厅 <i class="fa fa-arrow-right ml-2"></i>
			</a>
		</div>
	</div>
</section>

<!-- 客户评价 -->
<section class="py-16 bg-white">
	<div class="container mx-auto px-4">
		<div class="text-center mb-12">
			<h2 class="text-3xl font-bold mb-4">客户评价</h2>
			<p class="text-gray-600 max-w-2xl mx-auto">听听我们的客户怎么说，他们的真实反馈是我们不断进步的动力。</p>
		</div>

		<div class="grid grid-cols-1 md:grid-cols-3 gap-8">
			<!-- 评价1 -->
			<div class="bg-neutral rounded-xl p-8 shadow-sm card-hover">
				<div class="flex items-center mb-4">
					<img src="https://picsum.photos/id/64/100/100" alt="用户头像" class="w-12 h-12 rounded-full object-cover mr-4">
					<div>
						<h4 class="font-bold">张先生</h4>
						<div class="flex text-yellow-400">
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
						</div>
					</div>
				</div>
				<p class="text-gray-600">
					"蓝调西餐厅的环境非常优雅，服务周到，牛排的口感恰到好处，是我和妻子约会的首选之地。"
				</p>
			</div>

			<!-- 评价2 -->
			<div class="bg-neutral rounded-xl p-8 shadow-sm card-hover">
				<div class="flex items-center mb-4">
					<img src="https://picsum.photos/id/65/100/100" alt="用户头像" class="w-12 h-12 rounded-full object-cover mr-4">
					<div>
						<h4 class="font-bold">李女士</h4>
						<div class="flex text-yellow-400">
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star-half-o"></i>
						</div>
					</div>
				</div>
				<p class="text-gray-600">
					"川味居的麻婆豆腐真是一绝，麻辣适中，口感丰富，价格也很实惠，值得推荐给所有喜欢川菜的朋友。"
				</p>
			</div>

			<!-- 评价3 -->
			<div class="bg-neutral rounded-xl p-8 shadow-sm card-hover">
				<div class="flex items-center mb-4">
					<img src="https://picsum.photos/id/91/100/100" alt="用户头像" class="w-12 h-12 rounded-full object-cover mr-4">
					<div>
						<h4 class="font-bold">王先生</h4>
						<div class="flex text-yellow-400">
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
							<i class="fa fa-star"></i>
						</div>
					</div>
				</div>
				<p class="text-gray-600">
					"日料馆的刺身非常新鲜，摆盘也很精致，服务人员专业且有礼貌，是我在这一区域找到的最正宗的日料店。"
				</p>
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
					<li><a href="contact.jsp" class="footer-link">联系我们</a></li>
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

	// 平滑滚动
	document.querySelectorAll('a[href^="#"]').forEach(anchor => {
		anchor.addEventListener('click', function (e) {
			e.preventDefault();
			const targetId = this.getAttribute('href');
			if (targetId !== '#') {
				const targetElement = document.querySelector(targetId);
				if (targetElement) {
					window.scrollTo({
						top: targetElement.offsetTop - 80,
						behavior: 'smooth'
					});

					// 关闭移动菜单
					if (!mobileMenu.classList.contains('max-h-0')) {
						mobileMenu.classList.remove('max-h-96');
						mobileMenu.classList.add('max-h-0');
						mobileMenuButton.innerHTML = '<i class="fa fa-bars text-2xl"></i>';
					}
				}
			}
		});
	});
</script>
</body>
</html>
