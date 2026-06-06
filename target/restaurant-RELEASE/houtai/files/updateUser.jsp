<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.group_13.model.User" %>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改用户信息</title>
    <base href="<%=basePath%>"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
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
            padding: 20px;
        }

        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        h2 {
            color: #165DFF;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid #E5E9F2;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        h2 i {
            font-size: 20px;
        }

        .error {
            color: #F53F3F;
            background-color: #FFF2F2;
            padding: 10px 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            border-left: 3px solid #F53F3F;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #4E5969;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #DCDFE6;
            border-radius: 4px;
            font-size: 14px;
            transition: all 0.3s;
        }

        .form-group input:focus {
            border-color: #165DFF;
            outline: none;
            box-shadow: 0 0 0 2px rgba(22, 93, 255, 0.2);
        }

        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            transition: all 0.3s;
            width: 100%;
        }

        .btn-primary {
            background-color: #165DFF;
            color: white;
        }

        .btn-primary:hover {
            background-color: #0D47A1;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(22, 93, 255, 0.3);
        }

        .btn-primary:active {
            transform: translateY(0);
            box-shadow: none;
        }

        .required::after {
            content: " *";
            color: #F53F3F;
            margin-left: 4px;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h2><i class="fas fa-user-circle"></i> 修改用户信息</h2>

    <jsp:useBean id="user" class="com.group_13.model.User" scope="request" />

    <form action="UserServlet?flag=updateUser" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="uid" value="${user.uid}">

        <div class="form-group">
            <label for="uname" class="required">用户名:</label>
            <input type="text" id="uname" name="uname" value="${user.uname}" required>
        </div>

        <div class="form-group">
            <label for="upwd" class="required">密码:</label>
            <input type="password" id="upwd" name="upwd" value="${user.upwd}" required>
        </div>

        <div class="form-group">
            <label for="adress" class="required">地址:</label>
            <input type="text" id="adress" name="adress" value="${user.adress}" required>
        </div>

        <div class="form-group">
            <label for="phone" class="required">电话:</label>
            <input type="text" id="phone" name="phone" value="${user.phone}" required>
        </div>

        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save"></i>
            提交修改
        </button>
    </form>
</div>
</body>
</html>