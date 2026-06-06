<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <base href="<%=basePath%>"/>
    <title>登录成功 - group_13</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#165DFF',
                        secondary: '#0A2463',
                        accent: '#3E92CC',
                        success: '#10B981',
                        neutral: '#F5F7FA',
                        dark: '#1E293B',
                    },
                    fontFamily: {
                        inter: ['Inter', 'sans-serif'],
                    },
                    animation: {
                        'float': 'float 3s ease-in-out infinite',
                        'fade-in': 'fadeIn 0.8s ease-in-out forwards',
                        'scale-in': 'scaleIn 0.6s ease-out forwards',
                    },
                    keyframes: {
                        float: {
                            '0%, 100%': { transform: 'translateY(0)' },
                            '50%': { transform: 'translateY(-10px)' },
                        },
                        fadeIn: {
                            '0%': { opacity: '0' },
                            '100%': { opacity: '1' },
                        },
                        scaleIn: {
                            '0%': { transform: 'scale(0.95)', opacity: '0' },
                            '100%': { transform: 'scale(1)', opacity: '1' },
                        }
                    }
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
            .btn-primary {
                @apply bg-gradient-to-r from-primary to-accent hover:shadow-xl text-white font-semibold py-4 px-8 rounded-lg transition-all duration-300 transform hover:-translate-y-1 hover:shadow-primary/30;
            }
            .btn-secondary {
                @apply bg-white border border-gray-200 hover:border-primary text-dark font-medium py-4 px-8 rounded-lg shadow-sm hover:shadow-md transition-all duration-300 transform hover:-translate-y-1;
            }
            .success-icon {
                @apply relative w-32 h-32 rounded-full bg-success/10 flex items-center justify-center mb-8 animate-float;
            }
            .success-icon::before {
                content: '';
                @apply absolute w-full h-full rounded-full bg-success/20 animate-ping opacity-75;
            }
            .glass-effect {
                @apply bg-white/80 backdrop-blur-md border border-white/20 shadow-xl;
            }
            .hero-pattern {
                background-image: radial-gradient(#165DFF 0.5px, transparent 0.5px), radial-gradient(#165DFF 0.5px, transparent 0.5px);
                background-size: 20px 20px;
                background-position: 0 0, 10px 10px;
                opacity: 0.05;
            }
        }
    </style>
</head>
<body class="bg-gradient-to-br from-primary/5 to-secondary/5 min-h-screen font-inter overflow-hidden">
<!-- 背景装饰 -->
<div class="absolute inset-0 hero-pattern"></div>
<div class="absolute top-0 left-0 w-full h-64 bg-gradient-to-b from-primary/10 to-transparent"></div>
<div class="absolute bottom-0 right-0 w-full h-64 bg-gradient-to-t from-secondary/10 to-transparent"></div>

<div class="container mx-auto px-4 py-12 relative z-10">
    <div class="max-w-3xl mx-auto glass-effect rounded-3xl overflow-hidden shadow-2xl animate-scale-in">
        <div class="p-8 md:p-12 text-center">
            <div class="success-icon mx-auto">
                <i class="fa fa-check-circle text-success text-7xl relative z-10"></i>
            </div>

            <h2 class="text-[clamp(2rem,5vw,3rem)] font-extrabold text-dark mb-4 tracking-tight">登录成功</h2>
            <p class="text-gray-600 text-lg md:text-xl mb-10 max-w-xl mx-auto">
                欢迎回来，<span class="font-semibold text-primary">${sessionScope.user.uname}</span>，您已成功登录 group_13
            </p>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 max-w-xl mx-auto">
                <a href="qiantai/index.jsp" class="btn-primary flex flex-col items-center justify-center p-6 rounded-xl">
                    <i class="fa fa-home text-3xl mb-3"></i>
                    <span class="font-medium text-lg">前往首页</span>
                </a>

                <a href="CarServlet?flag=queryCarAll" class="btn-secondary flex flex-col items-center justify-center p-6 rounded-xl">
                    <i class="fa fa-shopping-bag text-3xl mb-3 text-primary"></i>
                    <span class="font-medium text-lg">查看购物车</span>
                </a>
            </div>

            <div class="mt-12 pt-8 border-t border-gray-100">
                <p class="text-gray-500 text-sm md:text-base">
                    系统将在 <span id="countdown" class="font-semibold text-primary">5</span> 秒后自动跳转至首页
                </p>
            </div>
        </div>
    </div>
</div>

<script>
    // 自动跳转功能
    let countdown = 5;
    const countdownEl = document.getElementById('countdown');

    const timer = setInterval(() => {
        countdown--;
        countdownEl.textContent = countdown;

        if (countdown <= 0) {
            clearInterval(timer);
            window.location.href = "qiantai/index.jsp";
        }
    }, 1000);

    // 点击按钮立即跳转
    document.querySelectorAll('a').forEach(link => {
        link.addEventListener('click', () => {
            clearInterval(timer);
        });
    });

    // 添加页面载入动画
    document.addEventListener('DOMContentLoaded', () => {
        const elements = document.querySelectorAll('.animate-fade-in');
        elements.forEach((el, index) => {
            el.style.opacity = '0';
            el.style.animation = `fadeIn 0.5s ease-in-out forwards ${0.1 + index * 0.1}s`;
        });
    });
</script>
</body>
</html>