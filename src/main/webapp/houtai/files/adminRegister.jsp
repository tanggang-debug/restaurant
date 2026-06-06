<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <base href="<%=basePath%>"/>
    <title>添加管理员</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
</head>
<body>
    <div class="management-form">
        <div class="card-header">
            <h2 class="card-title">添加新管理员</h2>
        </div>
        
        <form action="AdminServlet?flag=add" method="post">
            <div class="form-group">
                <label for="aname">
                    <i class="fas fa-user"></i>
                    用户名
                </label>
                <input type="text" id="aname" name="aname" required>
            </div>
            
            <div class="form-group">
                <label for="apwd">
                    <i class="fas fa-lock"></i>
                    密码
                </label>
                <input type="password" id="apwd" name="apwd" required>
            </div>
            
            <div class="form-group">
                <label for="apwd2">
                    <i class="fas fa-lock"></i>
                    确认密码
                </label>
                <input type="password" id="apwd2" name="apwd2" required>
            </div>
            
            <div class="action-buttons">
                <button type="submit" class="btn-add">
                    <i class="fas fa-user-plus"></i>
                    添加管理员
                </button>
                <button type="reset" class="btn-delete">
                    <i class="fas fa-undo"></i>
                    重置
                </button>
            </div>
        </form>
        
        <div class="error-message">
            ${requestScope.error}
        </div>
    </div>
</body>
</html>