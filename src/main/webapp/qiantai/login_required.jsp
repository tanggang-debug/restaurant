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
    <title>请先登录</title>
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
            .btn-primary {
                @apply bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
            }
            .btn-secondary {
                @apply bg-gray-200 hover:bg-gray-300 text-dark font-medium py-3 px-6 rounded-lg shadow-sm hover:shadow-md transition-all duration-300 transform hover:-translate-y-0.5;
            }
        }
    </style>
</head>
<body class="bg-gradient-to-br from-primary/5 to-secondary/5 min-h-screen font-inter flex items-center justify-center">
<div class="container mx-auto px-4 py-12">
    <div class="max-w-md mx-auto bg-white rounded-2xl shadow-xl overflow-hidden transform transition-all duration-500 hover:shadow-2xl">
        <div class="bg-primary p-6 text-center">
            <div class="inline-flex items-center justify-center w-20 h-20 rounded-full bg-white/20 mb-4">
                <i class="fa fa-user-circle-o text-white text-4xl"></i>
            </div>
            <h2 class="text-[clamp(1.5rem,3vw,2rem)] font-bold text-white">请先登录</h2>
            <p class="text-white/80 mt-2">您需要登录才能访问此页面</p>
        </div>

        <div class="p-8">
            <div class="text-center mb-8">
                <p class="text-gray-600">您尚未登录，无法访问此页面。请登录或注册账号。</p>
            </div>

            <div class="space-y-4">
                <a href="UserServlet?flag=preLogin" class="btn-primary w-full flex items-center justify-center">
                    <i class="fa fa-sign-in mr-2"></i> 登录账号
                </a>

                <a href="UserServlet?flag=preLogin" class="btn-secondary w-full flex items-center justify-center">
                    <i class="fa fa-user-plus mr-2"></i> 注册账号
                </a>

                <a href="qiantai/index.jsp" class="text-primary hover:underline flex items-center justify-center mt-6">
                    <i class="fa fa-arrow-left mr-2"></i> 返回首页
                </a>
            </div>
        </div>
    </div>

    <div class="text-center mt-8 text-gray-500 text-sm">
        <p>如果您有任何问题，请联系客服</p>
        <p class="mt-1"><i class="fa fa-phone mr-1"></i> +86 10 8888 8888</p>
    </div>
</div>

<script>
    // 添加页面载入动画
    document.addEventListener('DOMContentLoaded', function() {
        const container = document.querySelector('.max-w-md');
        container.classList.add('opacity-0', 'translate-y-8');

        setTimeout(() => {
            container.classList.remove('opacity-0', 'translate-y-8');
        }, 100);
    });
</script>
</body>
</html>