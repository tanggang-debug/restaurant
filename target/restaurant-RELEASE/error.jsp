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
    <title>错误提示 - group_13</title>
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
                        error: '#EF4444',
                        neutral: '#F5F7FA',
                    },
                    fontFamily: {
                        inter: ['Inter', 'sans-serif'],
                    },
                    animation: {
                        'fade-in': 'fadeIn 0.8s ease-in-out forwards',
                        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
                    },
                    keyframes: {
                        fadeIn: {
                            '0%': { opacity: '0' },
                            '100%': { opacity: '1' },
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
                @apply bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg shadow-md hover:shadow-lg transition-all duration-300 transform hover:-translate-y-0.5;
            }
            .error-icon {
                @apply relative w-24 h-24 rounded-full bg-error/10 flex items-center justify-center mb-6 animate-pulse-slow;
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

<div class="container mx-auto px-4 py-12 relative z-10">
    <div class="max-w-md mx-auto glass-effect rounded-3xl overflow-hidden animate-fade-in">
        <div class="p-8 text-center">
            <div class="error-icon mx-auto">
                <i class="fa fa-exclamation-circle text-error text-5xl"></i>
            </div>

            <h2 class="text-3xl font-bold text-dark mb-2">发生错误</h2>
            <p class="text-gray-600 mb-6">操作未能成功完成</p>

            <div class="bg-error/5 border border-error/20 rounded-lg p-4 mb-8 text-left">
                <h3 class="font-medium text-error mb-2 flex items-center">
                    <i class="fa fa-info-circle mr-2"></i> 错误详情
                </h3>
                <p class="text-gray-700 text-sm whitespace-pre-wrap">${requestScope.error}</p>
            </div>

            <a href="javascript:history.back()" class="btn-primary w-full flex items-center justify-center">
                <i class="fa fa-arrow-left mr-2"></i> 返回上一页
            </a>

<%--            <a href="qiantai/index.jsp" class="text-primary hover:underline inline-block mt-4">--%>
<%--                返回首页--%>
<%--            </a>--%>
        </div>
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