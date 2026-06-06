<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <base href="<%=basePath%>"/>
    <title>餐厅信息管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script type="text/javascript" src="My97DatePicker/WdatePicker.js"></script>
    <script type="text/javascript" src="houtai/kindeditor/kindeditor.js"></script>
    <style type="text/css">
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
            padding: 30px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .header {
            background: linear-gradient(135deg, #165DFF 0%, #0A42CC 100%);
            color: white;
            padding: 20px 40px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .header h2 {
            font-size: 24px;
            font-weight: 600;
            margin: 0;
        }

        .header i {
            font-size: 28px;
        }

        .content {
            padding: 40px;
        }

        .form-group {
            margin-bottom: 30px;
        }

        .form-group label {
            display: block;
            margin-bottom: 12px;
            color: #334155;
            font-weight: 500;
            font-size: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 16px 20px;
            border: 1px solid #DCDFE6;
            border-radius: 6px;
            font-size: 16px;
            transition: all 0.3s;
            line-height: 1.5;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #165DFF;
            outline: none;
            box-shadow: 0 0 0 3px rgba(22, 93, 255, 0.2);
        }

        .file-upload {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .file-upload input {
            flex: 1;
        }

        .preview-img-container {
            margin-top: 20px;
            padding: 20px;
            border: 2px dashed #E5E9F2;
            border-radius: 8px;
            text-align: center;
            min-height: 150px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .preview-img {
            max-width: 250px;
            max-height: 250px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .empty-preview {
            color: #9CA3AF;
            font-size: 16px;
        }

        .empty-preview i {
            font-size: 50px;
            margin-bottom: 15px;
        }

        .btn {
            padding: 14px 30px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s;
            font-family: "Microsoft YaHei", sans-serif;
        }

        .btn-primary {
            background-color: #165DFF;
            color: white;
            box-shadow: 0 4px 12px rgba(22, 93, 255, 0.3);
        }

        .btn-primary:hover {
            background-color: #0D47A1;
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(22, 93, 255, 0.4);
        }

        .btn-primary:active {
            transform: translateY(0);
            box-shadow: 0 2px 8px rgba(22, 93, 255, 0.2);
        }

        .required::after {
            content: " *";
            color: #F53F3F;
            margin-left: 6px;
        }

        .editor-container {
            border: 1px solid #DCDFE6;
            border-radius: 6px;
            overflow: hidden;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            .container {
                border-radius: 0;
                box-shadow: none;
            }

            .header {
                padding: 15px 20px;
            }

            .header h2 {
                font-size: 20px;
            }

            .header i {
                font-size: 24px;
            }

            .content {
                padding: 25px;
            }

            .form-group label {
                font-size: 15px;
            }

            .file-upload {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
        }
    </style>
</head>

<body>
<form name="fom" id="fom" method="post" action="RestaurantServlet?flag=updateRest" enctype="multipart/form-data">
    <div class="container">
        <div class="header">
            <i class="fas fa-utensils"></i>
            <h2>餐厅信息修改</h2>
        </div>
        <div class="content">
            <table width="100%" border="0" cellpadding="0" cellspacing="0">
                <tr>
                    <td>
                        <table width="100%" border="0" cellpadding="4" cellspacing="1">
                            <tr>
                                <td>
                                    <table border="0" cellpadding="0" cellspacing="0" style="width:100%">
                                        <TR>
                                            <TD width="100%">
                                                <fieldset>
                                                    <legend style="font-size: 18px; padding: 0 15px;">餐厅信息</legend>
                                                    <table border="0" cellpadding="8" cellspacing="10" style="width:100%">
                                                        <tr>
                                                            <td class="form-label" style="width: 180px; font-size: 16px;">餐厅名称:</td>
                                                            <td>
                                                                <input name="rname" type="text" class="text" value="${restaurant.rname}" />
                                                            </td>
                                                        </tr>
                                                        <input type="hidden" name="rid" value="${restaurant.rid}">
                                                        <tr>
                                                            <td class="form-label">餐厅图片:</td>
                                                            <td>
                                                                <div class="file-upload">
                                                                    <input class="text" type="file" name="rimg" />
                                                                </div>
                                                                <div class="preview-img-container">
                                                                    <c:if test="${not empty restaurant.rimg}">
                                                                        <img src="${pageContext.request.contextPath}${restaurant.rimg}" alt="餐厅图片" class="preview-img">
                                                                    </c:if>
                                                                    <c:if test="${empty restaurant.rimg}">
                                                                        <div class="empty-preview">
                                                                            <i class="fas fa-image"></i>
                                                                            <p>暂无图片</p>
                                                                        </div>
                                                                    </c:if>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="form-label">餐厅描述:</td>
                                                            <td>
                                                                <div class="editor-container">
                                                                    <textarea name="rintroduce" id="content" cols="100" rows="10">${restaurant.rintroduce}</textarea>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <br />
                                                </fieldset>
                                            </TD>
                                        </TR>
                                        <TR>
                                            <TD colspan="2" align="center" height="60px">
                                                <input type="submit" name="Submit" value="完成修改" class="btn btn-primary" />
                                            </TD>
                                        </TR>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</form>

<script type="text/javascript">
    KE.show({
        id: 'content',
        width: '100%',
        height: '350px'
    });  // 通过id属性指定富文本编辑器作用在对应的文本域对象

    function tishi() {
        var a = confirm('数据库中保存有该课程基本信息，您可以修改或保留该信息。');
        if (a != true) return false;
        window.open("冲突页.htm", "", "depended=0,alwaysRaised=1,width=800,height=400,location=0,menubar=0,resizable=0,scrollbars=0,status=0,toolbar=0");
    }

    function check() {
        document.getElementById("aa").style.display = "";
    }
</script>
</body>
</html>