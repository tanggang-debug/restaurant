<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
        <form action="FoodServlet?flag=queryAllFood" method="post">
            <div class="form-group">
                <label for="searchName">
                    <i class="fas fa-search"></i>
                    搜索菜品
                </label>
                <input type="text" name="fname" id="searchName" value="${fname}" placeholder="输入菜品名称搜索">
            </div>
            <div class="form-group">
                <label for="restaurant">
                    <i class="fas fa-utensils"></i>
                    所属餐厅
                </label>
                <select name="rid" id="restaurant">
                    <option value="">全部餐厅</option>
                    <c:forEach items="${restaurantList}" var="restaurant">
                        <option value="${restaurant.rid}" ${rid == restaurant.rid ? 'selected' : ''}>${restaurant.rname}</option>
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
        <a href="FoodServlet?flag=preQuery" class="btn-add">
            <i class="fas fa-plus"></i>
            添加菜品
        </a>
    </div>

    <div class="management-table">
        <table>
            <thead>
                <tr>
                    <th>序号</th>
                    <th>菜品名称</th>
                    <th>菜系名称</th>
                    <th>餐厅名称</th>
                    <th>菜品价格</th>
                    <th>菜品图片</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${pageBean.list}" var="f" varStatus="vs">
                    <tr>
                        <td>${vs.count}</td>
                        <td>${f.fname}</td>
                        <td>${f.cname}</td>
                        <td>${f.rname}</td>
                        <td>${f.fprice}</td>
                        <td>
                            <img src="${f.fimg}" alt="${f.fname}" style="width: 100px; height: 100px; object-fit: cover; border-radius: 4px;" onerror="this.src='houtai/images/error.jpeg';this.onerror=null;">
                        </td>
                        <td class="action-buttons">
                            <a href="FoodServlet?flag=preUpdata&fid=${f.fid}&rid=${f.rid}&cid=${f.cid}" class="btn-edit">
                                <i class="fas fa-edit"></i>
                                编辑
                            </a>
                            <a href="javascript:void(0)" onclick="confirmDelete(${f.fid})" class="btn-delete">
                                <i class="fas fa-trash-alt"></i>
                                删除
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <c:if test="${empty pageBean.list}">
        <div class="empty-state">
            <i class="fas fa-utensils"></i>
            <h3>暂无菜品数据</h3>
            <p>系统中还没有任何菜品记录</p>
        </div>
    </c:if>

    <!-- 分页控制 -->
    <div class="pagination-container">
        <form id="pageForm" action="FoodServlet?flag=queryAllFood" method="post">
            <input type="hidden" name="index" id="index" value=""/>
            <input type="hidden" name="size" id="size" value=""/>
            <input type="hidden" name="fname" value="${fname}"/>
            <input type="hidden" name="rid" value="${rid}"/>
            <div class="pagination">
                <a href="javascript:change(1,${pageBean.size})" class="page-item">首页</a>
                <c:if test="${pageBean.index == 1}">
                    <span class="page-item disabled">上一页</span>
                </c:if>
                <c:if test="${pageBean.index != 1}">
                    <a href="javascript:change(${pageBean.index-1},${pageBean.size})" class="page-item">上一页</a>
                </c:if>
                <c:forEach items="${pageBean.numbers}" var="number">
                    <c:if test="${pageBean.index == number}">
                        <span class="page-item active">${number}</span>
                    </c:if>
                    <c:if test="${pageBean.index != number}">
                        <a href="javascript:change(${number},${pageBean.size})" class="page-item">${number}</a>
                    </c:if>
                </c:forEach>
                <c:if test="${pageBean.index == pageBean.totalPageCount}">
                    <span class="page-item disabled">下一页</span>
                </c:if>
                <c:if test="${pageBean.index != pageBean.totalPageCount}">
                    <a href="javascript:change(${pageBean.index+1},${pageBean.size})" class="page-item">下一页</a>
                </c:if>
                <a href="javascript:change(${pageBean.totalPageCount},${pageBean.size})" class="page-item">末页</a>
            </div>
            <div class="pagination-controls">
                <span>每页显示</span>
                <select onchange="change(1,this.value)" class="page-size-select">
                    <c:forEach begin="5" end="30" step="5" var="num">
                        <option value="${num}" <c:if test="${pageBean.size == num}">selected</c:if>>${num}</option>
                    </c:forEach>
                </select>
                <span>条</span>
                <span class="page-jump">
                    跳转到第
                    <input type="text" id="pageIndex" class="jump-input" size="1">
                    页
                    <button type="button" onclick="changeIndex(${pageBean.size})" class="btn-jump">跳转</button>
                </span>
                <span class="total-count">
                    共计 ${pageBean.totalCount} 条数据
                </span>
            </div>
        </form>
    </div>

    <script>
        function confirmDelete(fid) {
            if(confirm('确定要删除这个菜品吗？')) {
                window.location.href = 'FoodServlet?flag=deleteFood&fid=' + fid;
            }
        }

        function change(index, size) {
            document.getElementById("index").value = index;
            document.getElementById("size").value = size;
            document.getElementById("pageForm").submit();
        }

        function changeIndex(size) {
            var index = document.getElementById("pageIndex").value;
            if(index > 0) {
                change(index, size);
            }
        }
    </script>

    <style>
        .management-table img {
            transition: transform 0.3s;
        }
        
        .management-table img:hover {
            transform: scale(1.5);
            cursor: pointer;
        }
        .pagination-container {
            margin: 20px 0;
            padding: 0 24px;
        }
        .pagination {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-bottom: 16px;
        }
        .page-item {
            padding: 8px 16px;
            border: 1px solid #e1e1e1;
            border-radius: 4px;
            color: #495057;
            text-decoration: none;
            transition: all 0.3s;
        }
        .page-item:hover {
            background: #f8f9fa;
            border-color: #4a6bff;
            color: #4a6bff;
        }
        .page-item.active {
            background: #4a6bff;
            border-color: #4a6bff;
            color: white;
        }
        .page-item.disabled {
            color: #adb5bd;
            pointer-events: none;
        }
        .pagination-controls {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 16px;
            font-size: 14px;
        }
        .page-size-select {
            padding: 4px 8px;
            border: 1px solid #e1e1e1;
            border-radius: 4px;
        }
        .page-jump {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .jump-input {
            width: 50px;
            padding: 4px 8px;
            border: 1px solid #e1e1e1;
            border-radius: 4px;
            text-align: center;
        }
        .btn-jump {
            padding: 4px 12px;
            background: #4a6bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn-jump:hover {
            background: #3a1fd1;
        }
        .total-count {
            color: #6c757d;
        }
    </style>
</body>
</html>
