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
    <title>菜品管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
</head>
<body>
    <div class="search-form">
        <form action="DishServlet?flag=search" method="post">
            <div class="form-group">
                <label for="searchName">
                    <i class="fas fa-search"></i>
                    搜索菜品
                </label>
                <input type="text" id="searchName" name="searchName" placeholder="输入菜品名称搜索">
            </div>
            <div class="form-group">
                <label for="restaurant">
                    <i class="fas fa-store"></i>
                    所属餐厅
                </label>
                <select id="restaurant" name="rid">
                    <option value="">全部餐厅</option>
                    <c:forEach items="${restaurantList}" var="restaurant">
                        <option value="${restaurant.rid}">${restaurant.rname}</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn-search">
                <i class="fas fa-search"></i>
                搜索
            </button>
        </form>
    </div>

    <div class="action-buttons" style="padding: 0 24px;">
        <a href="files/addFood.jsp" class="btn-add">
            <i class="fas fa-plus"></i>
            添加菜品
        </a>
    </div>

    <div class="management-table">
        <table>
            <thead>
                <tr>
                    <th>选择</th>
                    <th>序号</th>
                    <th>菜品名称</th>
                    <th>菜系名称</th>
                    <th>餐厅名称</th>
                    <th>菜品价格</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${pageBean.list}" var="f" varStatus="vs">
                    <tr>
                        <td><input type="checkbox" name="delid"/></td>
                        <td>${vs.count}</td>
                        <td>${f.fname}</td>
                        <td>${f.cname}</td>
                        <td>${f.rname}</td>
                        <td>${f.fprice}</td>
                        <td class="action-buttons">
                            <a href="FoodServlet?flag=toUpdate&fid=${f.fid}" class="btn-edit">
                                <i class="fas fa-edit"></i>
                                编辑
                            </a>
                            <a href="FoodServlet?flag=delete&fid=${f.fid}" class="btn-delete">
                                <i class="fas fa-trash-alt"></i>
                                删除
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>