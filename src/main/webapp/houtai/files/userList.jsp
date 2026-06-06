<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <base href="<%=basePath%>"/>
    <title>用户管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
</head>
<body>
<div class="search-form">
    <form action="UserServlet?flag=queryAll" method="post">
        <div class="form-group">
            <label for="searchName">
                <i class="fas fa-search"></i>
                搜索用户
            </label>
            <input type="text" name="uname" id="searchName" value="${uname}" placeholder="输入用户名搜索">
        </div>
        <button type="submit" class="btn-search">
            <i class="fas fa-search"></i>
            搜索
        </button>
    </form>
</div>

<div class="management-table">
    <table>
        <thead>
        <tr>
            <th>选择</th>
            <th>序号</th>
            <th>用户名</th>
            <th>地址</th>
            <th>电话</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${pageBean.list}" var="user" varStatus="vs">
            <tr>
                <td><input type="checkbox" name="delid"/></td>
                <td>${vs.count}</td>
                <td>${user.uname}</td>
                <td>${user.adress}</td>
                <td>${user.phone}</td>
                <td class="action-buttons">
                    <a href="javascript:void(0)" onclick="deleteUser(${user.uid},event)" class="btn-delete">
                        <i class="fas fa-trash-alt"></i>
                        删除
                    </a>
                    <a href="UserServlet?flag=edit&uid=${user.uid}" class="btn-edit">
                        <i class="fas fa-edit"></i>
                        修改
                    </a>
<%--                    <a href="houtai/files/updateUser.jsp?uid=${user.uid}" class="btn-edit">--%>
<%--                        <i class="fas fa-edit"></i>--%>
<%--                        修改--%>
<%--                    </a>--%>

                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<c:if test="${empty pageBean.list}">
    <div class="empty-state">
        <i class="fas fa-users"></i>
        <h3>暂无用户数据</h3>
        <p>系统中还没有任何用户记录</p>
    </div>
</c:if>

<!-- 分页控制 -->
<div class="pagination-container">
    <form id="pageForm" action="UserServlet?flag=queryAll" method="post">
        <input type="hidden" name="index" id="index" value=""/>
        <input type="hidden" name="size" id="size" value=""/>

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
    function deleteUser(uid, event) {
        event.stopPropagation();
        console.log('deleteUser called with uid:', uid);
        const result = confirm('确定要删除这个用户吗？');
        console.log('Confirm result:', result);
        if (result) {
            console.log('Redirecting to:', 'UserServlet?flag=delete&uid=' + uid);
            window.location.href = 'UserServlet?flag=delete&uid=' + uid;
        }
    }

    function change(index, size) {
        document.getElementById("index").value = index;
        document.getElementById("size").value = size;
        document.getElementById("pageForm").submit();
    }

    function changeIndex(size) {
        var index = document.getElementById("pageIndex").value;
        change(index, size);
    }
</script>

<style>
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
