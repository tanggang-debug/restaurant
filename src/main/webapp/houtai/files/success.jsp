<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加管理员成功</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#165DFF',
                        success: '#36D399'
                    }
                }
            }
        }
    </script>
</head>
<body class="font-sans bg-gray-50 min-h-screen flex items-center justify-center p-4">
<div class="max-w-md w-full bg-white rounded-xl shadow-lg p-8 text-center">
    <div class="inline-flex items-center justify-center w-20 h-20 rounded-full bg-blue-50 text-primary mb-6">
        <i class="fa fa-check-circle text-5xl text-success"></i>
    </div>
    <h2 class="text-3xl font-bold text-gray-900 mb-2">添加管理员成功</h2>
    <p class="text-gray-600 mb-8">新管理员账号已成功创建，可开始使用系统功能。</p>

<%--    <div class="flex justify-center gap-4">--%>
<%--        <a href="#" class="bg-primary text-white px-6 py-3 rounded-lg font-medium hover:bg-blue-700 transition-colors">--%>
<%--            <i class="fa fa-list-ul mr-2"></i>查看管理员列表--%>
<%--        </a>--%>
<%--        <a href="#" class="bg-white text-primary border border-primary px-6 py-3 rounded-lg font-medium hover:bg-blue-50 transition-colors">--%>
<%--            <i class="fa fa-plus mr-2"></i>继续添加--%>
<%--        </a>--%>
<%--    </div>--%>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const card = document.querySelector('.bg-white');
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';

        setTimeout(() => {
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, 300);
    });
</script>
</body>
</html>