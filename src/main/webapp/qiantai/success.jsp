<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE HTML>
<html>
<head>
	<base href="<%=basePath%>"/>
	<title>支付成功 - group_13</title>
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<style>
		* {
			margin: 0;
			padding: 0;
			box-sizing: border-box;
			font-family: 'Open Sans', sans-serif;
		}

		body {
			background: linear-gradient(135deg, #f5f7fa 0%, #e4ecfb 100%);
			min-height: 100vh;
			display: flex;
			align-items: center;
			justify-content: center;
			padding: 20px;
		}

		.success-container {
			max-width: 450px;
			width: 100%;
			background: #fff;
			border-radius: 15px;
			box-shadow: 0 10px 30px rgba(22, 93, 255, 0.1);
			padding: 40px;
			text-align: center;
			position: relative;
			overflow: hidden;
			animation: fadeInUp 0.8s ease forwards;
		}

		.success-container::before {
			content: '';
			position: absolute;
			top: 0;
			left: 0;
			width: 100%;
			height: 5px;
			background: linear-gradient(90deg, #165DFF 0%, #3E92CC 100%);
		}

		.success-icon {
			width: 120px;
			height: 120px;
			background: rgba(22, 93, 255, 0.1);
			border-radius: 50%;
			margin: 0 auto 20px;
			display: flex;
			align-items: center;
			justify-content: center;
			position: relative;
			animation: pulse 2s infinite;
		}

		.success-icon i {
			font-size: 50px;
			color: #165DFF;
			animation: scaleIn 0.5s ease forwards;
		}

		.success-title {
			font-size: 28px;
			font-weight: 700;
			color: #1E293B;
			margin-bottom: 10px;
			animation: fadeIn 0.6s ease forwards;
		}

		.success-message {
			font-size: 16px;
			color: #64748B;
			margin-bottom: 30px;
			animation: fadeIn 0.7s ease forwards;
		}

		.success-btn {
			display: inline-block;
			padding: 14px 40px;
			background: linear-gradient(90deg, #165DFF 0%, #3E92CC 100%);
			color: #fff;
			border-radius: 50px;
			font-size: 16px;
			font-weight: 600;
			text-decoration: none;
			box-shadow: 0 8px 20px rgba(22, 93, 255, 0.25);
			transition: all 0.3s ease;
			animation: fadeIn 0.8s ease forwards;
		}

		.success-btn:hover {
			transform: translateY(-3px);
			box-shadow: 0 10px 25px rgba(22, 93, 255, 0.3);
		}

		.success-btn:active {
			transform: translateY(1px);
			box-shadow: 0 4px 10px rgba(22, 93, 255, 0.3);
		}

		@keyframes fadeInUp {
			from {
				opacity: 0;
				transform: translateY(30px);
			}
			to {
				opacity: 1;
				transform: translateY(0);
			}
		}

		@keyframes fadeIn {
			from {
				opacity: 0;
			}
			to {
				opacity: 1;
			}
		}

		@keyframes scaleIn {
			from {
				opacity: 0;
				transform: scale(0.5);
			}
			to {
				opacity: 1;
				transform: scale(1);
			}
		}

		@keyframes pulse {
			0% {
				box-shadow: 0 0 0 0 rgba(22, 93, 255, 0.4);
			}
			70% {
				box-shadow: 0 0 0 15px rgba(22, 93, 255, 0);
			}
			100% {
				box-shadow: 0 0 0 0 rgba(22, 93, 255, 0);
			}
		}

		@media (max-width: 576px) {
			.success-container {
				padding: 30px 20px;
			}

			.success-title {
				font-size: 24px;
			}

			.success-message {
				font-size: 14px;
			}

			.success-btn {
				padding: 12px 30px;
				font-size: 14px;
			}
		}
	</style>
	<script>
		document.addEventListener('DOMContentLoaded', function() {
			// 添加自动跳转功能（可选）
			setTimeout(function() {
				window.location.href = "qiantai/index.jsp";
			}, 5000); // 5秒后自动跳转
		});
	</script>
</head>
<body>
<div class="success-container">
	<div class="success-icon">
		<i class="fa fa-check-circle"></i>
	</div>
	<h2 class="success-title">支付成功</h2>
	<p class="success-message">感谢您的购买，您的订单已支付成功。</p>
	<a href="qiantai/index.jsp" class="success-btn">
		<i class="fa fa-home mr-2"></i> 返回首页
	</a>
</div>
</body>
</html>