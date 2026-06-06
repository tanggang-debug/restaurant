<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>
<!DOCTYPE HTML>
<html lang="zh-CN">
<head>
    <base href="<%=basePath%>"/>
    <title>group_13 - 联系我们</title>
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
                text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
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
            <a href="qiantai/index.jsp" class="flex items-center space-x-2">
                <img src="qiantai/images/logo.png" alt="group_13 Logo" class="h-10 w-auto">
                <span class="text-xl font-bold text-primary hidden sm:inline">group_13</span>
            </a>

            <!-- 桌面导航 -->
            <nav class="hidden md:flex items-center space-x-8">
                <a href="qiantai/index.jsp" class="nav-link">首页</a>
                <a href="RestaurantShowAllServlet?flag=servicee" class="nav-link">餐厅</a>
                <a href="UserServlet?flag=preLogin" class="nav-link">登录注册</a>
                <a href="qiantai/contact.jsp" class="nav-link text-primary font-medium">联系我们</a>
                <a href="CarServlet?flag=queryCarAll"
                   class="relative flex items-center space-x-1 text-primary font-medium transition-colors duration-300">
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
        <div id="mobile-menu"
             class="md:hidden bg-white shadow-lg rounded-b-xl overflow-hidden max-h-0 transition-all duration-300 ease-in-out mt-2">
            <div class="container mx-auto px-4 py-3 flex flex-col space-y-4">
                <a href="qiantai/index.jsp"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">首页</a>
                <a href="RestaurantShowAllServlet?flag=servicee"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">餐厅</a>
                <a href="UserServlet?flag=preLogin"
                   class="py-2 px-4 hover:bg-gray-50 rounded-lg transition-colors duration-200">登录注册</a>
                <a href="qiantai/contact.jsp"
                   class="py-2 px-4 text-primary font-medium hover:bg-gray-50 rounded-lg transition-colors duration-200">联系我们</a>
                <a href="CarServlet?flag=queryCarAll"
                   class="py-2 px-4 flex items-center space-x-2 hover:bg-gray-50 rounded-lg transition-colors duration-200">
                    <i class="fa fa-shopping-bag"></i>
                    <span>购物车 (${sessionScope.cartItemCount != null ? sessionScope.cartItemCount : 0})</span>
                </a>
            </div>
        </div>
    </div>
</header>

<!-- 联系我们区域 -->
<section class="py-12 flex-grow">
    <div class="container mx-auto px-4">
        <div class="max-w-6xl mx-auto">
            <div class="bg-white rounded-2xl shadow-xl overflow-hidden">
                <div class="p-6 md:p-8">
                    <div class="mb-8">
                        <h2 class="text-3xl font-bold text-dark">联系我们</h2>
                        <p class="text-gray-600 mt-2">我们期待您的反馈和建议，有任何问题请随时联系我们</p>
                    </div>

                    <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
                        <!-- 联系表单 -->
                        <div class="bg-neutral rounded-xl p-6 md:p-8 card-hover">
                            <h3 class="text-xl font-semibold mb-6">发送消息</h3>
                            <form>
                                <div class="mb-4">
                                    <label for="name" class="block text-gray-700 font-medium mb-2">姓名</label>
                                    <input type="text" id="name" placeholder="请输入您的姓名" class="input-field">
                                </div>

                                <div class="mb-4">
                                    <label for="email" class="block text-gray-700 font-medium mb-2">电子邮箱</label>
                                    <input type="email" id="email" placeholder="请输入您的电子邮箱" class="input-field">
                                </div>

                                <div class="mb-4">
                                    <label for="phone" class="block text-gray-700 font-medium mb-2">联系电话</label>
                                    <input type="tel" id="phone" placeholder="请输入您的联系电话" class="input-field">
                                </div>

                                <div class="mb-4">
                                    <label for="subject" class="block text-gray-700 font-medium mb-2">主题</label>
                                    <input type="text" id="subject" placeholder="请输入消息主题" class="input-field">
                                </div>

                                <div class="mb-6">
                                    <label for="message" class="block text-gray-700 font-medium mb-2">消息内容</label>
                                    <textarea id="message" rows="4" placeholder="请输入您的消息内容..."
                                              class="input-field"></textarea>
                                </div>

                                <button type="submit" class="btn-primary w-full">
                                    <i class="fa fa-paper-plane mr-2"></i> 发送消息
                                </button>
                            </form>
                        </div>

                        <!-- 联系信息 -->
                        <div class="space-y-6">
                            <!-- 联系方式卡片 -->
                            <div class="bg-neutral rounded-xl p-6 md:p-8 card-hover">
                                <h3 class="text-xl font-semibold mb-6">联系方式</h3>
                                <div class="space-y-4">
                                    <div class="flex items-start space-x-4">
                                        <div class="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                                            <i class="fa fa-map-marker text-xl"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-medium text-gray-800">地址</h4>
                                            <p class="text-gray-600">北京市朝阳区建国路88号</p>
                                        </div>
                                    </div>

                                    <div class="flex items-start space-x-4">
                                        <div class="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                                            <i class="fa fa-phone text-xl"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-medium text-gray-800">电话</h4>
                                            <p class="text-gray-600">+86 10 8888 8888</p>
                                        </div>
                                    </div>

                                    <div class="flex items-start space-x-4">
                                        <div class="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                                            <i class="fa fa-envelope text-xl"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-medium text-gray-800">电子邮箱</h4>
                                            <p class="text-gray-600">info@group_13.com</p>
                                        </div>
                                    </div>

                                    <div class="flex items-start space-x-4">
                                        <div class="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                                            <i class="fa fa-clock-o text-xl"></i>
                                        </div>
                                        <div>
                                            <h4 class="font-medium text-gray-800">营业时间</h4>
                                            <p class="text-gray-600">周一至周五: 10:00 - 22:00</p>
                                            <p class="text-gray-600">周六至周日: 9:00 - 23:00</p>
                                            <p class="text-gray-600">节假日: 9:00 - 23:00</p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- 地图卡片 -->
                            <div class="bg-neutral rounded-xl p-6 md:p-8 card-hover">
                                <h3 class="text-xl font-semibold mb-6">地理位置</h3>
                                <div class="rounded-lg overflow-hidden h-64 md:h-80">
                                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d803187.8113675824!2d-120.11910914056458!3d38.15292455846902!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x808fb9fe5f285e3d%3A0x8b5109a227086f55!2sCalifornia%2C+USA!5e0!3m2!1sen!2sin!4v1423829283333"
                                            frameborder="0" style="border:0; width: 100%; height: 100%;"
                                            allowfullscreen></iframe>
                                </div>
                            </div>
                        </div>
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

    // 表单验证
    document.querySelector('form').addEventListener('submit', function (e) {
        e.preventDefault();
        // 这里可以添加表单验证逻辑
        alert('您的消息已发送，我们会尽快回复您！');
        this.reset();
    });
</script>
</body>
</html>