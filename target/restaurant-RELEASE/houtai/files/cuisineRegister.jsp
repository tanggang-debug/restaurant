<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <base href="<%=basePath%>"/>
    <title>添加菜系</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
</head>
<body>
    <div class="form-container">
        <h2 class="form-title">
            <i class="fas fa-utensils"></i>
            添加新菜系
        </h2>
        
        <form class="add-form" name="fom" id="fom" action="CuisineServlet?flag=add" method="post">
            <div class="form-group">
                <label for="restaurant">
                    <i class="fas fa-store"></i>
                    所属餐厅
                </label>
                <select id="restaurant" name="rid" class="form-control" required>
                    <option value="">--请选择餐厅--</option>
                    <c:forEach items="${restList}" var="restaurant">
                        <option value="${restaurant.rid}">${restaurant.rname}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="name">
                    <i class="fas fa-tag"></i>
                    菜系名称
                </label>
                <input type="text" id="name" name="name" class="form-control" required placeholder="请输入菜系名称">
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-submit">
                    <i class="fas fa-save"></i>
                    保存
                </button>
                <a href="CuisineServlet?flag=findCuisineByPage" class="btn-cancel">
                    <i class="fas fa-times"></i>
                    取消
                </a>
            </div>
        </form>
    </div>

    <style>
        .form-container {
            max-width: 800px;
            margin: 20px auto;
            padding: 24px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .form-title {
            margin: 0 0 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid #e1e1e1;
            color: #2d3748;
            font-size: 24px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .add-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            color: #4a5568;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            color: #4a6bff;
        }

        .form-control {
            padding: 8px 12px;
            border: 1px solid #e1e1e1;
            border-radius: 4px;
            font-size: 16px;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: #4a6bff;
            box-shadow: 0 0 0 2px rgba(74, 107, 255, 0.2);
            outline: none;
        }

        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 24px;
        }

        .btn-submit {
            padding: 8px 16px;
            background: #4a6bff;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
        }

        .btn-submit:hover {
            background: #3451db;
        }

        .btn-cancel {
            padding: 8px 16px;
            background: #e2e8f0;
            color: #4a5568;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
        }

        .btn-cancel:hover {
            background: #cbd5e0;
        }
    </style>
</body>
</html>
