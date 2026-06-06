<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>group_13 - 注册</title>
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
                        dark: '#1E293B'
                    },
                    fontFamily: {
                        inter: ['Inter', 'sans-serif'],
                    },
                }
            }
        }
    </script>

    <style type="text/tailwindcss">
        .flag {

        }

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
        }
    </style>

    <style>
        body {
            font-family: 'Inter', sans-serif;
        }

        .form-input:focus {
            @apply ring-2 ring-primary/50 ring-offset-2 ring-offset-white;
        }

        .btn-primary {
            @apply bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-0.5;
        }

        .nav-link {
            @apply relative text-gray-700 hover:text-primary transition-colors duration-300 after:absolute after:bottom-0 after:left-0 after:h-0.5 after:w-0 after:bg-primary after:transition-all after:duration-300 hover:after:w-full;
        }

        .section-title {
            @apply text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-6;
        }

        .form-label {
            @apply block text-sm font-medium text-gray-700 mb-1.5;
        }

        .form-field {
            @apply mb-5;
        }

        .card {
            @apply bg-white rounded-2xl shadow-xl overflow-hidden transition-all duration-300 hover:shadow-2xl;
        }

        .hero-gradient {
            background: linear-gradient(135deg, #165DFF 0%, #0A2463 100%);
        }

        .checkbox-container {
            @apply flex items-center space-x-2 cursor-pointer;
        }

        .checkbox-custom {
            @apply w-5 h-5 border border-gray-300 rounded bg-white focus:ring-primary/50 transition-all duration-200;
        }

        .checkbox-custom:checked {
            @apply bg-primary border-primary;
        }

        .error-message {
            @apply text-red-500 text-sm mt-1.5;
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
            <a href="qiantai/login.jsp" class="nav-link text-primary font-medium">登录注册</a>
            <a href="qiantai/contact.jsp" class="nav-link">联系我们</a>
            <a href="CarServlet?flag=queryCarAll"
               class="relative flex items-center space-x-1 text-gray-700 hover:text-primary transition-colors duration-300">
                <i class="fa fa-shopping-bag text-xl"></i>
                <span class="absolute -top-2 -right-2 bg-primary text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">0</span>
            </a>
        </nav>

        <!-- 移动端菜单按钮 -->
        <button id="mobile-menu-button" class="md:hidden text-gray-700 focus:outline-none">
            <i class="fa fa-bars text-2xl"></i>
        </button>
    </div>

    <!-- 移动端导航菜单 -->
    <div id="mobile-menu"
         class="md:hidden bg-white shadow-lg rounded-b-xl overflow-hidden max-h-0 transition-all duration-300 ease-in-out">
        <div class="container mx-auto px-4 py-3 flex flex-col space-y-4">
            <a href="qiantai/index.jsp"
               class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">首页</a>
            <a href="RestaurantShowAllServlet?flag=servicee"
               class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">餐厅</a>
            <a href="qiantai/login.jsp" class="py-2 px-4 bg-primary/10 text-primary rounded-lg font-medium">登录注册</a>
            <a href="qiantai/contact.jsp" class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
            <a href="CarServlet?flag=queryCarAll"
               class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
                <i class="fa fa-shopping-bag"></i>
                <span>购物车</span>
            </a>
        </div>
    </div>
</header>

<!-- 英雄区域 -->
<section class="hero-gradient py-12 md:py-20 text-white text-center">
    <div class="container mx-auto px-4">
        <h1 class="text-[clamp(2rem,5vw,3.5rem)] font-bold mb-4 text-shadow">欢迎加入 group_13</h1>
        <p class="text-[clamp(1rem,2vw,1.25rem)] max-w-2xl mx-auto opacity-90">
            创建您的账户，开始享受我们的优质服务和美食体验</p>
    </div>
</section>

<!-- 注册表单 -->
<section class="py-12 md:py-20">
    <div class="container mx-auto px-4">
        <div class="max-w-4xl mx-auto">
            <div class="card">
                <div class="grid md:grid-cols-5">
                    <!-- 左侧装饰 -->
                    <div class="md:col-span-2 hero-gradient p-8 flex flex-col justify-center items-center hidden md:flex">
                        <div class="text-white text-center">
                            <i class="fa fa-user-circle-o text-6xl mb-6 text-white/90"></i>
                            <h3 class="text-2xl font-bold mb-4">已有账户?</h3>
                            <p class="mb-6 opacity-90">立即登录以享受更多会员专属服务</p>
                            <a href="qiantai/login.jsp"
                               class="inline-block bg-white text-primary hover:bg-gray-100 font-medium py-2 px-6 rounded-lg shadow-md transition-all duration-300 transform hover:-translate-y-0.5">
                                立即登录
                            </a>
                        </div>
                    </div>

                    <!-- 右侧表单 -->
                    <div class="md:col-span-3 p-8 md:p-12">
                        <h2 class="text-2xl md:text-3xl font-bold text-dark mb-8">创建新账户</h2>

                        <!-- 错误消息 -->
                        <div class="mb-6">
                            <h3 class="error-message">${requestScope.error }</h3>
                        </div>

                        <form action="UserServlet?flag=register" method="post" class="flag">
                            <!-- 个人信息 -->
                            <div class="mb-8">
                                <h3 class="text-lg font-semibold text-gray-800 mb-4 pb-2 border-b border-gray-200">
                                    个人信息</h3>

                                <div class="form-field">
                                    <label for="uname" class="form-label">用户名 <span
                                            class="text-red-500">*</span></label>
                                    <input type="text" id="uname" name="uname"
                                           class="form-input w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none transition-custom"
                                           placeholder="请输入您的用户名" required>
                                </div>

                                <div class="form-field">
                                    <label for="adress" class="form-label">住址 <span
                                            class="text-red-500">*</span></label>
                                    <input type="text" id="adress" name="adress"
                                           class="form-input w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none transition-custom"
                                           placeholder="请输入您的住址" required>
                                </div>

                                <div class="form-field">
                                    <label for="phone" class="form-label">联系方式 <span
                                            class="text-red-500">*</span></label>
                                    <input type="text" id="phone" name="phone"
                                           class="form-input w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none transition-custom"
                                           placeholder="请输入您的手机号码" required>
                                </div>

<%--                                <div class="form-field">--%>
<%--                                    <label class="checkbox-container">--%>
<%--                                        <input type="checkbox" name="checkbox" checked class="checkbox-custom">--%>
<%--                                        <span class="text-sm text-gray-700" aria-required="true">同意用户隐私安全协议书</span>--%>
<%--                                    </label>--%>
<%--                                </div>--%>
                            </div>

                            <!-- 登录信息 -->
                            <div class="mb-8">
                                <h3 class="text-lg font-semibold text-gray-800 mb-4 pb-2 border-b border-gray-200">
                                    登录信息</h3>

                                <div class="form-field">
                                    <label for="upwd" class="form-label">密码 <span
                                            class="text-red-500">*</span></label>
                                    <input type="password" id="upwd" name="upwd"
                                           class="form-input w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none transition-custom"
                                           placeholder="请输入密码" required>
                                </div>

<%--                                <div class="form-field">--%>
<%--                                    <label for="upwd2" class="form-label">确认密码 <span--%>
<%--                                            class="text-red-500">*</span></label>--%>
<%--                                    <input type="password" id="upwd2" name="upwd2"--%>
<%--                                           class="form-input w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none transition-custom"--%>
<%--                                           placeholder="请再次输入密码" required>--%>
<%--                                </div>--%>
                            </div>

                            <!-- 提交按钮 -->
                            <div class="pt-4">
                                <button type="submit" class="btn-primary w-full" onclick="confirmPassword()">
                                    立即注册
                                </button>
                                <p class="text-center text-gray-600 mt-4 text-sm">
                                    已有账户? <a href="qiantai/login.jsp"
                                                 class="text-primary hover:underline">立即登录</a>
                                </p>
                            </div>
                        </form>
                    </div>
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
                    <li><a href="qiantai/index.jsp"
                           class="text-gray-400 hover:text-white transition-colors duration-300">首页</a></li>
                    <li><a href="/restaurant/RestaurantShowAllServlet?flag=servicee"
                           class="text-gray-400 hover:text-white transition-colors duration-300">餐厅</a></li>
                    <li><a href="qiantai/login.jsp"
                           class="text-gray-400 hover:text-white transition-colors duration-300">登录注册</a></li>
                    <li><a href="qiantai/contact.jsp"
                           class="text-gray-400 hover:text-white transition-colors duration-300">联系我们</a></li>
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

    // 添加表单验证（示例）
    document.querySelector('form').addEventListener('submit', function (e) {
        // 这里可以添加表单验证逻辑
        // e.preventDefault(); // 取消注释此行以阻止表单提交
    });
</script>
</body>
</html>
