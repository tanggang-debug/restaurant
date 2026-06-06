<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>修改菜品信息</title>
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
            max-width: 800px;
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

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #DCDFE6;
            border-radius: 4px;
            font-size: 14px;
            transition: all 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #165DFF;
            outline: none;
            box-shadow: 0 0 0 2px rgba(22, 93, 255, 0.2);
        }

        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }

        .preview-img-container {
            margin-top: 10px;
            padding: 15px;
            border: 1px dashed #DCDFE6;
            border-radius: 4px;
            text-align: center;
        }

        .preview-img {
            max-width: 180px;
            max-height: 180px;
            border-radius: 4px;
            margin-bottom: 10px;
        }

        .file-upload {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .file-upload input {
            flex: 1;
        }

        .small {
            font-size: 12px;
            color: #86909C;
            margin-top: 5px;
        }

        .btn-group {
            display: flex;
            gap: 15px;
            margin-top: 10px;
        }

        .btn {
            padding: 10px 20px;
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

        .btn-secondary {
            background-color: #F2F3F5;
            color: #4E5969;
            border: 1px solid #DCDFE6;
        }

        .btn-secondary:hover {
            background-color: #E5E6EB;
            border-color: #C9CDD4;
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

            .btn-group {
                flex-direction: column;
                gap: 10px;
            }

            .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h2><i class="fas fa-utensils"></i> 修改菜品信息</h2>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form id="foodForm" action="FoodServlet?flag=update" method="post" enctype="multipart/form-data">
        <input type="hidden" name="fid" value="${food.fid}">
        <input type="hidden" name="rid" value="${rid}">

        <div class="form-group">
            <label for="fname" class="required">菜品名称:</label>
            <input type="text" id="fname" name="fname" value="${food.fname}" required>
        </div>

        <div class="form-group">
            <label for="restaurant">所属餐厅:</label>
            <select id="restaurant" name="rid" onchange="getCuisine()">
                <c:forEach items="${rlist}" var="r">
                    <option value="${r.rid}" <c:if test="${r.rid == rid}">selected</c:if>>${r.rname}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label for="cuinise">所属菜系:</label>
            <select id="cuinise" name="cid">
                <c:forEach items="${clist}" var="c">
                    <option value="${c.cid}" <c:if test="${c.cid == food.cid}">selected</c:if>>${c.cname}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label for="fprice" class="required">菜品价格:</label>
            <input type="number" id="fprice" step="0.01" name="fprice" value="${food.fprice}" required>
        </div>

        <div class="form-group">
            <label for="fintroduce">菜品介绍:</label>
            <textarea id="fintroduce" name="fintroduce" rows="5">${food.fintroduce}</textarea>
        </div>

        <div class="form-group">
            <label>当前图片:</label>
            <div class="preview-img-container">
                <c:if test="${not empty food.fimg}">
                    <img src="${pageContext.request.contextPath}${food.fimg}" alt="菜品图片" class="preview-img">
                </c:if>
                <c:if test="${empty food.fimg}">
                    <i class="fas fa-image" style="font-size: 40px; color: #C9CDD4; margin-bottom: 10px;"></i>
                    <p>暂无图片</p>
                </c:if>
            </div>
        </div>

        <div class="form-group">
            <label for="fimg">上传新图片:</label>
            <div class="file-upload">
                <input type="file" id="fimg" name="fimg">
            </div>
            <p class="small">若不选择新图片，将使用当前图片</p>
        </div>

        <div class="form-group">
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i>
                    保存修改
                </button>
                <button type="button" onclick="history.back()" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    返回
                </button>
            </div>
        </div>
    </form>
</div>

<script>
    // 根据选择的餐厅动态加载菜系
    function getCuisine() {
        var rid = document.getElementById("restaurant").value;
        if (rid > 0) {
            document.getElementById('foodForm').action = "FoodServlet?flag=preQueryRestaurant&biao=true&rid=" + rid;
            document.getElementById("foodForm").submit();
        }
    }
</script>
</body>
</html>