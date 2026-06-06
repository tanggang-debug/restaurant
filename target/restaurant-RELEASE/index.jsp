<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<html lang="zh-CN">
<head>
    <base href="<%=basePath%>"/>
    <title>group_13 - 访问入口</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta charset="UTF-8">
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
                @apply bg-gradient-to-r from-primary to-accent hover:shadow-xl text-white font-semibold py-4 px-8 rounded-xl transition-all duration-300 transform hover:-translate-y-1 hover:shadow-primary/30;
            }
            .portal-card {
                @apply bg-white rounded-2xl shadow-lg p-8 text-center transition-all duration-300 hover:shadow-xl hover:-translate-y-2;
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
    <div class="max-w-4xl mx-auto text-center">
        <h1 class="text-[clamp(2.5rem,5vw,4rem)] font-extrabold text-dark mb-4 tracking-tight animate-fade-in">
            group_13
        </h1>
        <p class="text-gray-600 text-xl mb-12 max-w-2xl mx-auto animate-fade-in" style="animation-delay: 0.2s">
            选择您要访问的系统入口
        </p>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-8 max-w-3xl mx-auto">
            <!-- 用户端入口 -->
            <div class="portal-card animate-scale-in" style="animation-delay: 0.3s">
                <div class="w-20 h-20 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-6">
                    <i class="fa fa-user text-primary text-3xl"></i>
                </div>
                <h3 class="text-2xl font-bold text-dark mb-3">用户端</h3>
                <p class="text-gray-600 mb-6">浏览商品、下单购买、查看订单</p>
                <a href="qiantai/index.jsp" class="btn-primary inline-flex items-center justify-center w-full">
                    <i class="fa fa-arrow-right mr-2"></i> 进入用户端
                </a>
            </div>

            <!-- 管理端入口 -->
            <div class="portal-card animate-scale-in" style="animation-delay: 0.5s">
                <div class="w-20 h-20 bg-secondary/10 rounded-full flex items-center justify-center mx-auto mb-6">
                    <i class="fa fa-cog text-secondary text-3xl"></i>
                </div>
                <h3 class="text-2xl font-bold text-dark mb-3">管理端</h3>
                <p class="text-gray-600 mb-6">订单管理、商品管理、数据统计</p>
                <a href="houtai/login.jsp" class="btn-primary inline-f
                ex items-center justify-center w-full bg-gradient-to-r from-secondary to-primary">
                    <i class="fa fa-arrow-right mr-2"></i> 进入管理端
                </a>
            </div>
        </div>

        <div class="mt-16 text-center animate-fade-in" style="animation-delay: 0.7s">
            <p class="text-gray-500 text-sm">
                如有疑问，请联系技术支持 <a href="mailto:support@group_13.com" class="text-primary hover:underline">support@group_13.com</a>
            </p>
        </div>
    </div>
</div>

<script>
    // 添加页面载入动画
    document.addEventListener('DOMContentLoaded', function() {
        // 可以添加更多交互效果
    });
</script>
</body>
</html>