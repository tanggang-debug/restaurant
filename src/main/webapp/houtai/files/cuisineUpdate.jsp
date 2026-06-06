<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<base href="<%=basePath%>"/>
	<title>菜系管理</title>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	<style type="text/css">
		/* 全局样式 */
		* {
			margin: 0;
			padding: 0;
			box-sizing: border-box;
			font-family: "Microsoft YaHei", sans-serif;
		}

		body {
			background-color: #f5f7fa;
			color: #333;
			line-height: 1.6;
		}

		/* 主容器样式 */
		.container {
			max-width: 1200px;
			margin: 0 auto;
			padding: 20px;
		}

		/* 头部样式 */
		.header {
			background: linear-gradient(135deg, #165DFF 0%, #0A42CC 100%);
			color: white;
			padding: 15px 30px;
			border-radius: 8px 8px 0 0;
			box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
		}

		.header h1 {
			font-size: 20px;
			font-weight: 600;
			display: flex;
			align-items: center;
		}

		.header i {
			margin-right: 10px;
			font-size: 22px;
		}

		/* 内容区域样式 */
		.content {
			background-color: white;
			border-radius: 0 0 8px 8px;
			box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
			padding: 20px;
		}

		/* 表格样式 */
		.table-container {
			width: 100%;
			overflow-x: auto;
		}

		.CContent {
			width: 100%;
			border-collapse: collapse;
			margin-top: 15px;
		}

		.tablestyle_title {
			background: linear-gradient(135deg, #E8F3FF 0%, #D0E4FF 100%);
			color: #165DFF;
			font-size: 18px;
			font-weight: 600;
			padding: 12px 15px;
			border-radius: 6px 6px 0 0;
			text-align: left;
		}

		.CPanel {
			padding: 20px;
			background-color: white;
		}

		/* 表单样式 */
		fieldset {
			border: 1px solid #DCDFE6;
			border-radius: 6px;
			padding: 15px;
			margin-bottom: 20px;
		}

		legend {
			color: #165DFF;
			font-weight: 600;
			padding: 0 10px;
		}

		table {
			width: 100%;
			border-collapse: collapse;
		}

		table tr {
			border-bottom: 1px solid #E9EEF3;
		}

		table tr:last-child {
			border-bottom: none;
		}

		table td {
			padding: 12px 10px;
		}

		.table-label {
			width: 120px;
			color: #4E5969;
			font-weight: 500;
		}

		/* 输入框样式 */
		.text {
			padding: 8px 12px;
			border: 1px solid #DCDFE6;
			border-radius: 4px;
			font-size: 14px;
			width: 100%;
			transition: border-color 0.3s;
		}

		.text:focus {
			border-color: #165DFF;
			outline: none;
			box-shadow: 0 0 0 2px rgba(22, 93, 255, 0.2);
		}

		select.text {
			appearance: none;
			background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%234E5969' d='M6 8.5L2.5 5l.7-.7L6 7.1l2.8-2.8.7.7z'/%3E%3C/svg%3E");
			background-repeat: no-repeat;
			background-position: right 10px center;
			background-size: 12px;
		}

		/* 按钮样式 */
		.button {
			padding: 8px 20px;
			background-color: #165DFF;
			color: white;
			border: none;
			border-radius: 4px;
			font-size: 14px;
			font-weight: 500;
			cursor: pointer;
			transition: all 0.3s;
			display: inline-flex;
			align-items: center;
			justify-content: center;
			gap: 6px;
		}

		.button:hover {
			background-color: #0D47A1;
			transform: translateY(-2px);
			box-shadow: 0 4px 12px rgba(22, 93, 255, 0.3);
		}

		.button:active {
			transform: translateY(0);
			box-shadow: none;
		}

		.button i {
			font-size: 14px;
		}

		/* 返回按钮样式 */
		.back-button {
			margin-top: 20px;
			padding: 8px 20px;
			background-color: #F2F3F5;
			color: #4E5969;
			border: 1px solid #DCDFE6;
			border-radius: 4px;
			font-size: 14px;
			cursor: pointer;
			transition: all 0.3s;
			display: inline-flex;
			align-items: center;
			justify-content: center;
			gap: 6px;
		}

		.back-button:hover {
			background-color: #E5E6EB;
			border-color: #C9CDD4;
		}

		.back-button i {
			font-size: 14px;
		}

		/* 错误提示样式 */
		.error-message {
			padding: 10px 15px;
			margin-bottom: 15px;
			background-color: #FFF2F2;
			border-left: 3px solid #F53F3F;
			color: #C53030;
			border-radius: 0 4px 4px 0;
			font-size: 14px;
		}

		/* 响应式设计 */
		@media (max-width: 768px) {
			.container {
				padding: 10px;
			}

			.header {
				padding: 10px 15px;
			}

			.header h1 {
				font-size: 16px;
			}

			.content {
				padding: 15px;
			}

			.table-label {
				width: 100px;
			}
		}
	</style>
</head>
<body>
<div class="container">
	<div class="header">
		<h1><i class="fas fa-utensils"></i> 菜系管理</h1>
	</div>
	<div class="content">
		<form name="fom" id="fom" action="CuisineServlet?flag=update" method="post">
			<!-- 使用隐藏表单域传递当前学生的id -->
			<input type="hidden" name="cid" value="${cui.cid }"/>
			<table width="100%" border="0" cellspacing="0" cellpadding="0">
				<tr>
					<td>
						<table id="subtree1" style="DISPLAY: ;" width="100%" border="0" cellpadding="0" cellspacing="0">
							<tr>
								<td>
									<table width="95%" border="0" align="center" cellpadding="0" cellspacing="0">
										<tr><td height="40" class="font42">

											<table class="CContent" border="0" cellpadding="0" cellspacing="0">
												<tr>
													<th class="tablestyle_title">菜系信息显示</th>
												</tr>
												<tr>
													<td class="CPanel">
														<table border="0" cellpadding="0" cellspacing="0" style="width:100%">
															<TR>
																<TD width="100%">
																	<fieldset style="height:100%;">
																		<legend>菜系信息</legend>
																		<c:if test="${not empty requestScope.error}">
																			<div class="error-message">${requestScope.error}</div>
																		</c:if>
																		<table border="0" cellpadding="2" cellspacing="1" style="width:100%">
																			<tr>
																				<td class="table-label">菜系名称:</td>
																				<td>
																					<input name="cname" type="text" class="text" style="width:154px" value="${cui.cname }" />
																				</td>
																			</tr>
																			<tr>
																				<td class="table-label">所属饭店:</td>
																				<td>
																					<select name="rid" class="text">
																						<option selected="selected" value="-1">==请选择==</option>
																						<option value="0" <c:if test="${empty cui.rid}">selected</c:if>>暂未选择饭店</option>
																						<c:forEach items="${restList }" var="rest">
																							<option value="${rest.rid }"
																									<c:if test="${cui.rid == rest.rid }">selected</c:if>
																							>${rest.rname }</option>
																						</c:forEach>
																					</select>
																				</td>
																			</tr>
																		</table>
																		<br />
																	</fieldset>
																</TD>
															</TR>
														</TABLE>

													</td>
												</tr>

												<TR>
													<TD colspan="2" align="center" height="50px">
														<input type="submit" name="Submit" value="保存" class="button" />
													</TD>
												</TR>
											</TABLE>
										</td>
										</tr>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
			</td>
			</tr>
			</table>
		</form>
		<input type="button" value="返回" onclick="history.back()" class="back-button" />
	</div>
</div>

<script language="JavaScript" type="text/javascript">
	function tishi() {
		var a = confirm('数据库中保存有该学生基本信息，您可以修改或保留该信息。');
		if (a != true) return false;
		window.open("冲突页.htm", "", "depended=0,alwaysRaised=1,width=800,height=400,location=0,menubar=0,resizable=0,scrollbars=0,status=0,toolbar=0");
	}
	function check() {
		document.getElementById("aa").style.display = "";
	}
</script>
</body>
</html>