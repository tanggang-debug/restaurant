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
    <title>订单管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
</head>
<body>
<div class="search-form">
    <form id="fm" action="OrderServlet?flag=queryAllOrder" method="post">
        <div class="form-group">
            <label for="uname">
                <i class="fas fa-search"></i>
                搜索用户
            </label>
            <input name="uname" id="uname" type="text" value="${uname}" placeholder="输入用户名搜索"/>
        </div>
        <button type="submit" class="btn-search">
            <i class="fas fa-search"></i>
            查询
        </button>
        <button type="button" class="btn-cancel" onclick="clearForm()">
            <i class="fas fa-eraser"></i>
            清空
        </button>
        <a href="OrderServlet?flag=queryAllOrder" class="btn-add" style="margin-left: 8px;">
            <i class="fas fa-list"></i>
            全部
        </a>
    </form>
</div>

<div class="management-table">
    <table>
        <thead>
        <tr>
            <th>序号</th>
            <th>订单编号</th>
            <th>订单时间</th>
            <th>订单数量</th>
            <th>订单价格</th>
            <th>用户名</th>
            <th>用户地址</th>
            <th>联系方式</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${pageBean.list}" var="userAndOrder" varStatus="vs">
            <tr>
                <td>${vs.count}</td>
                <td>
                    <c:choose>
                        <c:when test="${userAndOrder.oid lt 10}">00${userAndOrder.oid}</c:when>
                        <c:when test="${userAndOrder.oid ge 10 and userAndOrder.oid lt 100}">0${userAndOrder.oid}</c:when>
                        <c:otherwise>${userAndOrder.oid}</c:otherwise>
                    </c:choose>
                </td>
                <td>${userAndOrder.otime}</td>
                <td>${userAndOrder.onum}</td>
                <td>${userAndOrder.ototal}</td>
                <td>${userAndOrder.uname}</td>
                <td>${userAndOrder.adress}</td>
                <td>${userAndOrder.phone}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<c:if test="${empty pageBean.list}">
    <div class="empty-state">
        <i class="fas fa-clipboard-list"></i>
        <h3>暂无订单数据</h3>
        <p>系统中还没有任何订单记录</p>
    </div>
</c:if>

<!-- 分页控制 -->
<div class="pagination-container">
    <form id="pageForm" action="OrderServlet?flag=queryAllOrder" method="post">
        <input type="hidden" name="index" id="index" value=""/>
        <input type="hidden" name="size" id="size" value=""/>
        <input type="hidden" name="uname" value="${uname}"/>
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
                    <button type="button" onclick="changeIndex(pageSize)" class="btn-jump">跳转</button>
                </span>
            <span class="total-count">
                    共计 ${pageBean.totalCount} 条数据
                </span>
        </div>
    </form>
</div>
<style>
    .btn-cancel {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 10px 24px;
        border: none;
        border-radius: 12px;
        font-size: 15px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s;
        background: #4a6bff;
        color: white;
    }


    /* 清空按钮专属样式（灰色系，突出"重置"功能） */
    .btn-clear {
        background-color: #64748b; /* 中性灰蓝色 */
        color: #ffffff;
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

<script>
    var pageSize = "${pageBean.size}";

    function clearForm() {
        document.getElementById("uname").value = "";
    }

    function change(index, size) {
        document.getElementById("index").value = index;
        document.getElementById("size").value = size;
        document.getElementById("pageForm").submit();
    }

    function changeIndex(size) {
        var index = document.getElementById("pageIndex").value;
        if (index > 0) {
            change(index, size);
        }
    }
</script>
</body>
</html>
