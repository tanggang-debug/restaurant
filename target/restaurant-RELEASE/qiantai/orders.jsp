<%@page import="com.group_13.model.Restaurant" %>
<%@page import="com.group_13.model.Total" %>
<%@page import="com.group_13.model.Cuisine" %>
<%@page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="a" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>
<!DOCTYPE html>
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
                text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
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

            .btn-cart {
                @apply bg-cart hover:bg-cart/90 text-white font-medium py-2 px-4 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
            }

            .card-hover {
                @apply transition-all duration-300 hover:shadow-xl hover:-translate-y-1;
            }

            .menu-category {
                @apply bg-white rounded-xl shadow-sm p-6 mb-6;
            }

            .menu-item {
                @apply flex justify-between items-center py-4 border-b border-gray-100 last:border-0;
            }
        }
    </style>
</head>
<body class="bg-neutral font-inter">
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
                <a href="qiantai/login.jsp" class="nav-link">登录注册</a>
                <a href="qiantai/contact.jsp" class="nav-link">联系我们</a>
                <a href="CarServlet?flag=queryCarAll"
                   class="relative flex items-center space-x-1 text-gray-700 hover:text-primary transition-colors duration-300">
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
        <div id="mobile-menu"
             class="md:hidden bg-white shadow-lg rounded-b-xl overflow-hidden max-h-0 transition-all duration-300 ease-in-out mt-2">
            <div class="container mx-auto px-4 py-3 flex flex-col space-y-4">
                <a href="UserServlet?flag=goToIndex"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">首页</a>
                <a href="RestaurantShowAllServlet?flag=servicee"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">餐厅</a>
                <a href="qiantai/login.jsp"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">登录注册</a>
                <a href="qiantai/contact.jsp"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
                <a href="CarServlet?flag=queryCarAll"
                   class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
                    <i class="fa fa-shopping-bag"></i>
                    <span>购物车 (${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0})</span>
                </a>
            </div>
        </div>
    </div>
</header>

<!-- 餐厅信息和菜单区域 -->
<section class="py-12 bg-gradient-to-br from-primary/5 to-secondary/5">
    <div class="container mx-auto px-4">
        <!-- 餐厅信息 -->
        <div class="bg-white rounded-2xl shadow-lg overflow-hidden mb-12">
            <div class="relative h-64 md:h-80">
                <img src="https://picsum.photos/id/42/1200/400" alt="餐厅照片" class="w-full h-full object-cover">
                <div class="absolute inset-0 bg-gradient-to-t from-dark/70 to-transparent"></div>
                <div class="absolute bottom-6 left-6 md:left-10 text-white">
                    <h1 class="text-3xl md:text-4xl font-bold mb-2" content="#${requestScope.rname}">${requestScope.rname}</h1>
                    <div class="flex items-center mb-3">
                        <div class="flex text-yellow-400 mr-3">
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star-half-o"></i>
                        </div>
                        <span class="text-white/80">4.8 (128 评价)</span>
                    </div>
                    <div class="flex items-center space-x-4">
                        <span class="bg-white/20 backdrop-blur-sm px-3 py-1 rounded-full text-sm">人均 ¥150</span>
                        <span class="bg-white/20 backdrop-blur-sm px-3 py-1 rounded-full text-sm">意大利菜</span>
                        <span class="bg-white/20 backdrop-blur-sm px-3 py-1 rounded-full text-sm">朝阳区</span>
                    </div>
                </div>
            </div>
            <div class="p-6 md:p-10">
                <div class="flex flex-col md:flex-row justify-between items-start md:items-center mb-8">
                    <div>
                        <h3 class="text-xl font-semibold mb-2">餐厅介绍</h3>
                        <p class="text-gray-600 max-w-2xl">
                            ${requestScope.rintroduce}</p>
                    </div>
                    <div class="mt-4 md:mt-0">
                        <%--						<a href="#" class="btn-primary flex items-center">--%>
                        <%--							<i class="fa fa-phone mr-2"></i> 立即预订--%>
                        <%--						</a>--%>
                    </div>
                </div>

                <!-- 餐厅特色 -->
                <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-8">
                    <div class="flex items-center space-x-3 p-3 bg-neutral rounded-lg">
                        <i class="fa fa-wifi text-primary text-xl"></i>
                        <span>免费WiFi</span>
                    </div>
                    <div class="flex items-center space-x-3 p-3 bg-neutral rounded-lg">
                        <i class="fa fa-car text-primary text-xl"></i>
                        <span>免费停车</span>
                    </div>
                    <div class="flex items-center space-x-3 p-3 bg-neutral rounded-lg">
                        <i class="fa fa-child text-primary text-xl"></i>
                        <span>儿童座椅</span>
                    </div>
                    <div class="flex items-center space-x-3 p-3 bg-neutral rounded-lg">
                        <i class="fa fa-credit-card text-primary text-xl"></i>
                        <span>多种支付</span>
                    </div>
                </div>

                <!-- 营业时间 -->
                <div class="flex items-center space-x-4 p-4 bg-primary/5 rounded-xl">
                    <i class="fa fa-clock-o text-primary text-xl"></i>
                    <div>
                        <h4 class="font-semibold">营业时间</h4>
                        <p class="text-gray-600">周一至周五: 10:00 - 22:00 | 周六至周日: 9:00 - 23:00</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- 菜单分类导航 -->
        <%--		<div class="bg-white rounded-xl shadow-sm p-4 mb-8">--%>
        <%--			<div class="flex overflow-x-auto pb-2 scrollbar-hide space-x-4">--%>
        <%--				<a href="#" class="btn-primary whitespace-nowrap">全部菜品</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">招牌菜</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">前菜</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">主食</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">沙拉</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">汤品</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">甜点</a>--%>
        <%--				<a href="#" class="btn-secondary whitespace-nowrap">饮品</a>--%>
        <%--			</div>--%>
        <%--		</div>--%>

        <!-- 菜单列表 -->
        <div class="space-y-8">
            <c:forEach items="${foodlist }" var="me" varStatus="vs">
                <div class="menu-category">
                    <h2 class="text-2xl font-bold mb-6 text-dark">${me.cname }</h2>

                    <c:forEach items="${list }" var="my" varStatus="vs">
                        <c:if test="${me.cid == my.cid&&my.fid!=0}">
                            <div class="menu-item">
                                <div class="flex items-center">
                                    <img src="${my.fimg}"
                                         onerror="this.src='qiantai/images/error.jpeg';this.onerror=null;"
                                         alt="${my.fname}" class="w-16 h-16 object-cover rounded-lg mr-4">
                                    <div>
                                        <h3 class="text-lg font-semibold">${my.fname}</h3>
                                        <p class="text-gray-500 text-sm mt-1">${my.fintroduce}</p>
                                    </div>
                                </div>
                                <div class="flex items-center space-x-3">
                                    <span class="text-primary font-bold">￥${my.fprice}</span>
                                    <a href="CarServlet?flag=addCar&fid=${my.fid}" class="btn-cart">
                                        <i class="fa fa-plus mr-1"></i> 加入
                                    </a>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </c:forEach>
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
            <p>© 2025 group_13. 保留所有权利 | 设计由 <a href="http://group_13.com/"
                                                             class="hover:text-white transition-colors duration-300">group_13</a>
                提供</p>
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

    // 菜单分类导航滚动效果
    const categoryNav = document.querySelector('.scrollbar-hide');
    let isDown = false;
    let startX;
    let scrollLeft;

    categoryNav.addEventListener('mousedown', (e) => {
        isDown = true;
        categoryNav.classList.add('cursor-grabbing');
        startX = e.pageX - categoryNav.offsetLeft;
        scrollLeft = categoryNav.scrollLeft;
    });

    categoryNav.addEventListener('mouseleave', () => {
        isDown = false;
        categoryNav.classList.remove('cursor-grabbing');
    });

    categoryNav.addEventListener('mouseup', () => {
        isDown = false;
        categoryNav.classList.remove('cursor-grabbing');
    });

    categoryNav.addEventListener('mousemove', (e) => {
        if (!isDown) return;
        e.preventDefault();
        const x = e.pageX - categoryNav.offsetLeft;
        const walk = (x - startX) * 2;
        categoryNav.scrollLeft = scrollLeft - walk;
    });
</script>
</body>
</html>
