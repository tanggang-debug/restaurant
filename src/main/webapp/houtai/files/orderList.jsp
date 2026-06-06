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
    <title>订单管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
</head>
<body>
    <div class="search-form">
        <form action="OrderServlet?flag=queryAllOrder" method="post">
            <div class="form-group">
                <label for="searchOrder">
                    <i class="fas fa-search"></i>
                    搜索订单
                </label>
                <input type="text" name="orderNumber" id="searchOrder" value="${orderNumber}" placeholder="输入订单号搜索">
            </div>
            <div class="form-group">
                <label for="orderStatus">
                    <i class="fas fa-filter"></i>
                    订单状态
                </label>
                <select name="status" id="orderStatus">
                    <option value="">全部状态</option>
                    <option value="0" ${status == '0' ? 'selected' : ''}>待付款</option>
                    <option value="1" ${status == '1' ? 'selected' : ''}>已付款</option>
                    <option value="2" ${status == '2' ? 'selected' : ''}>已发货</option>
                    <option value="3" ${status == '3' ? 'selected' : ''}>已完成</option>
                    <option value="4" ${status == '4' ? 'selected' : ''}>已取消</option>
                </select>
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
                    <th>序号</th>
                    <th>订单号</th>
                    <th>用户名</th>
                    <th>订单金额</th>
                    <th>下单时间</th>
                    <th>订单状态</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${pageBean.list}" var="order" varStatus="vs">
                    <tr>
                        <td>${vs.count}</td>
                        <td>${order.orderNumber}</td>
                        <td>${order.userName}</td>
                        <td>￥${order.totalAmount}</td>
                        <td>${order.orderTime}</td>
                        <td>
                            <span class="status-badge ${order.status == 0 ? 'status-pending' : 
                                                      order.status == 1 ? 'status-paid' :
                                                      order.status == 2 ? 'status-shipped' :
                                                      order.status == 3 ? 'status-completed' :
                                                      'status-cancelled'}">
                                ${order.status == 0 ? '待付款' :
                                 order.status == 1 ? '已付款' :
                                 order.status == 2 ? '已发货' :
                                 order.status == 3 ? '已完成' :
                                 '已取消'}
                            </span>
                        </td>
                        <td class="action-buttons">
                            <a href="OrderServlet?flag=detail&orderId=${order.orderId}" class="btn-view">
                                <i class="fas fa-eye"></i>
                                查看
                            </a>
                            <c:if test="${order.status == 1}">
                                <a href="javascript:void(0)" onclick="shipOrder(${order.orderId})" class="btn-ship">
                                    <i class="fas fa-shipping-fast"></i>
                                    发货
                                </a>
                            </c:if>
                            <c:if test="${order.status == 0}">
                                <a href="javascript:void(0)" onclick="cancelOrder(${order.orderId})" class="btn-cancel">
                                    <i class="fas fa-times"></i>
                                    取消
                                </a>
                            </c:if>
                        </td>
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
            <input type="hidden" name="orderNumber" value="${orderNumber}"/>
            <input type="hidden" name="status" value="${status}"/>
            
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
        function shipOrder(orderId) {
            if(confirm('确定要发货吗？')) {
                window.location.href = 'OrderServlet?flag=ship&orderId=' + orderId;
            }
        }

        function cancelOrder(orderId) {
            if(confirm('确定要取消这个订单吗？')) {
                window.location.href = 'OrderServlet?flag=cancel&orderId=' + orderId;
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
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
        }
        
        .status-pending {
            background-color: #fef3c7;
            color: #92400e;
        }
        
        .status-paid {
            background-color: #e0f2fe;
            color: #075985;
        }
        
        .status-shipped {
            background-color: #dbeafe;
            color: #1e40af;
        }
        
        .status-completed {
            background-color: #dcfce7;
            color: #166534;
        }
        
        .status-cancelled {
            background-color: #fee2e2;
            color: #991b1b;
        }
        
        .btn-view {
            background-color: #4a6bff;
        }
        
        .btn-ship {
            background-color: #10b981;
        }
        
        .btn-cancel {
            background-color: #ef4444;
        }
        
        .btn-view:hover {
            background-color: #3a1fd1;
        }
        
        .btn-ship:hover {
            background-color: #059669;
        }
        
        .btn-cancel:hover {
            background-color: #dc2626;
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

        #orderStatus {
            padding: 8px;
            border: 1px solid #e1e1e1;
            border-radius: 4px;
            background-color: white;
            min-width: 120px;
        }
    </style>
</body>
</html> 