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
    <title>添加菜品</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="houtai/css/management.css">
    <script type="text/javascript" src="houtai/kindeditor/kindeditor.js"></script>
    <script type="text/javascript">
        KE.show({
            id: 'fintroduce'
        });
    </script>
</head>
<body>
<div class="form-container">
    <h2 class="form-title">
        <i class="fas fa-utensils"></i>
        添加新菜品
    </h2>

    <form action="FoodServlet?flag=addFood" class="add-form" name="fom" id="fom" method="post"
          enctype="multipart/form-data">
        <div class="form-group">
            <label for="fname">
                <i class="fas fa-signature"></i>
                菜品名称
            </label>
            <input type="text" id="fname" name="fname" class="form-control" required placeholder="请输入菜品名称"
                   value="${fname}">
        </div>

        <div class="form-group">
            <label for="restaurant">
                <i class="fas fa-store"></i>
                所属餐厅
            </label>
            <select id="restaurant" name="rid" class="form-control" onchange="getCuisine()">
                <option value="-1">--请选择餐厅--</option>
                <c:forEach items="${rlist}" var="r">
                    <option value="${r.rid}"
                            <c:if test="${r.rid == requestScope.rid}">selected</c:if>>${r.rname}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label for="cuinise">
                <i class="fas fa-list"></i>
                菜系分类
            </label>
            <select id="cuinise" name="cid" class="form-control">
                <option value="-1">--请选择菜系--</option>
                <c:forEach items="${clist}" var="c">
                    <option value="${c.cid}">${c.cname}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label for="fprice">
                <i class="fas fa-tag"></i>
                菜品价格
            </label>
            <input type="number" id="fprice" name="fprice" class="form-control" required
                   value="<c:if test="${fprice != 0.0}">${requestScope.fprice}</c:if>"
                   placeholder="请输入菜品价格">
        </div>

        <div class="form-group">
            <label for="fintroduce">
                <i class="fas fa-align-left"></i>
                菜品描述
            </label>
            <textarea name="fintroduce" id="fintroduce" class="form-control" rows="8"
                      placeholder="请输入菜品描述">${requestScope.food.fintroduce}</textarea>
        </div>

        <div class="form-group">
            <label for="fimg">
                <i class="fas fa-image"></i>
                菜品图片
            </label>
            <div class="file-upload">
                <input type="file" id="fimg" name="fimg" class="form-control" accept="image/*" required>
                <div class="file-preview"></div>
            </div>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-submit">
                <i class="fas fa-save"></i>
                保存
            </button>
            <a href="FoodServlet?flag=queryAllFood" class="btn-cancel">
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

    .file-upload {
        position: relative;
    }

    .file-upload input[type="file"] {
        padding: 8px;
        background: #f8fafc;
    }

    .file-preview {
        margin-top: 8px;
        padding: 16px;
        background: #f8fafc;
        border: 1px dashed #e1e1e1;
        border-radius: 4px;
        text-align: center;
        color: #718096;
    }

    .form-actions {
        display: flex;
        gap: 12px;
        margin-top: 24px;
    }

    .btn-submit, .btn-cancel {
        padding: 10px 24px;
        border-radius: 4px;
        font-weight: 500;
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
        cursor: pointer;
        transition: all 0.3s;
    }

    .btn-submit {
        background: #4a6bff;
        color: white;
        border: none;
    }

    .btn-cancel {
        background: #e2e8f0;
        color: #4a5568;
        border: none;
    }

    .btn-submit:hover {
        background: #3a1fd1;
    }

    .btn-cancel:hover {
        background: #cbd5e0;
    }

    /* KindEditor 样式覆盖 */
    .ke-container {
        border-color: #e1e1e1 !important;
        border-radius: 4px;
    }

    .ke-toolbar {
        border-bottom-color: #e1e1e1 !important;
    }

    .ke-statusbar {
        border-top-color: #e1e1e1 !important;
    }
</style>

<script>
    // 图片预览功能
    document.getElementById('fimg').addEventListener('change', function (e) {
        const file = e.target.files[0];
        const preview = document.querySelector('.file-preview');

        if (file) {
            const reader = new FileReader();
            reader.onload = function (e) {
                preview.innerHTML = `
                        <img src="${e.target.result}" style="max-width: 200px; max-height: 200px;">
                        <p>${file.name}</p>
                    `;
            }
            reader.readAsDataURL(file);
        } else {
            preview.innerHTML = '未选择文件';
        }
    });

    function getCuisine() {
        var rid = document.getElementById("restaurant").value;
        if (rid > 0) {
            var fm = document.getElementById('fom');
            fm.action = "FoodServlet?flag=preQueryRestaurant&biao=false&rid=" + rid;
            fm.submit();
        }
    }
</script>
</body>
</html>
