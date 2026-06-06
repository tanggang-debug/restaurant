<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html>
	<head>
		<base href="<%=basePath%>"/>
		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>餐厅订餐管理系统</title>
		<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
		<link rel="stylesheet" href="houtai/css/management.css">
		<style>
			html, body {
				margin: 0;
				padding: 0;
				height: 100%;
				overflow: hidden;
				font-family: 'Segoe UI', Arial, sans-serif;
				background: #f4f6fb;
				min-width: 768px;
			}
			.frame-container {
				display: flex;
				flex-direction: column;
				height: 100vh;
			}
			.header {
				background: linear-gradient(90deg, #4a6bff 0%, #3a1fd1 100%);
				height: 64px;
				box-shadow: 0 4px 16px rgba(74,107,255,0.08);
				display: flex;
				align-items: center;
				justify-content: space-between;
				padding: 0 32px;
				min-height: 64px;
			}
			.logo-section {
				display: flex;
				align-items: center;
			}
			.logo-icon {
				color: white;
				font-size: 24px;
				margin-right: 16px;
			}
			.title {
				color: white;
				font-size: 22px;
				font-weight: 600;
				letter-spacing: 1px;
				margin: 0;
				text-shadow: 2px 2px 8px rgba(0,0,0,0.15);
			}
			.breadcrumb {
				color: rgba(255,255,255,0.85);
				font-size: 15px;
				display: flex;
				align-items: center;
			}
			.breadcrumb i {
				font-size: 12px;
				margin: 0 8px;
			}
			.breadcrumb a {
				color: #fff;
				text-decoration: none;
				font-weight: 500;
				transition: color 0.2s;
				display: flex;
				align-items: center;
			}
			.breadcrumb a:hover {
				color: #ffe082;
			}
			.breadcrumb a i {
				margin-right: 6px;
				font-size: 14px;
			}
			.main-container {
				display: flex;
				flex: 1;
				overflow: hidden;
			}
			iframe {
				border: none;
				margin: 0;
				padding: 0;
			}
			#leftFrame {
				width: 250px;
				height: 100%;
			}
			#mainFrame {
				flex: 1;
				height: 100%;
			}
		</style>
	</head>
	<body>
		<div class="frame-container">
			<div class="header">
				<div class="logo-section">
					<i class="fas fa-utensils logo-icon"></i>
					<h1 class="title">餐厅订餐管理系统</h1>
				</div>
				<div class="breadcrumb">
					<a href="#"><i class="fas fa-home"></i>首页</a>
					<i class="fas fa-chevron-right"></i>
					<a href="#"><i class="fas fa-tachometer-alt"></i>后台管理</a>
					<i class="fas fa-chevron-right"></i>
					<a href="#"><i class="fas fa-columns"></i>控制面板</a>
				</div>
			</div>
			<div class="main-container">
				<iframe src="houtai/files/left.jsp" name="leftFrame" id="leftFrame"></iframe>
				<iframe src="houtai/files/right.html" name="mainFrame" id="mainFrame"></iframe>
			</div>
		</div>
	</body>
</html>