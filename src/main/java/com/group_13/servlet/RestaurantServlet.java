package com.group_13.servlet;

import com.group_13.model.CuisineRestaurant;
import com.group_13.model.Restaurant;
import com.group_13.service.CuisineService;
import com.group_13.service.RestaurantService;
import com.group_13.service.impl.CuisineServiceImpl;
import com.group_13.service.impl.RestaurantServiceImpl;
import com.group_13.util.PageBean;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@WebServlet("/RestaurantServlet")
public class RestaurantServlet extends BaseServlet {
    RestaurantService restaurantService = new RestaurantServiceImpl();
    private static final long serialVersionUID = 1L;

    /**
     * 查询所有餐厅
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void findRestaurant(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        List<Restaurant> restaurantList = restaurantService.findAllRest();
        //3.存储获取的数据  在视图层中进行显示
        request.setAttribute("restaurantList", restaurantList);
        request.getRequestDispatcher("/houtai/files/restaurantList.jsp").forward(request, response);
    }

    /**
     * 添加餐厅
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
//    public void addRestaurant(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String name = request.getParameter("rname");
//        String img = request.getParameter("rimg");
//        String introduce = request.getParameter("rintroduce");
//        Enumeration<String> parameterNames = request.getParameterNames();
//        System.out.println("-----------------"+parameterNames);
//        System.out.println("-----------------"+request.getParameterMap());
//        Map<String, String[]> parameterMap = request.getParameterMap();
//        for(Map.Entry<String, String[]> entry : parameterMap.entrySet()) {
//            System.out.println("---------------"+entry.getKey());
//        }
//        Restaurant restaurant = new Restaurant();
//        restaurant.setRname(name);
//        restaurant.setRimg(img);
//        restaurant.setRintroduce(introduce);
//        log.info("------------------"+restaurant);
//        int result = restaurantService.addRest(restaurant);
//
//            if(result > 0) {
//                //显示添加页面
//                request.getRequestDispatcher("/RestaurantServlet?flag=queryAllRestaurant").forward(request,response);
//
//            }else {
//                //失败  回到添加的页面
//                request.setAttribute("error", "添加失败");
//                request.getRequestDispatcher("/houtai/files/restaurantAdd.jsp").forward(request, response);
//            }
//    }

    /**
     * 删除餐厅
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void delete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Integer rid = Integer.valueOf(request.getParameter("rid"));

        restaurantService.deleteRest(rid);

        response.sendRedirect(request.getContextPath() + "/RestaurantServlet?flag=queryAllRestaurant");
    }

    /**
     * 根据餐厅名和餐厅描述进行模糊查询
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void findAllRestByNameAndIntroduce(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String restName = request.getParameter("restName");
        String restDes = request.getParameter("restDes");

        List<Restaurant> restaurantList = restaurantService.FindAllRestByNameAndDes(restName, restDes);
        //3.存储获取的数据  在视图层中进行显示
        request.setAttribute("restaurantList", restaurantList);
        request.getRequestDispatcher("/houtai/files/restaurantList.jsp").forward(request, response);
    }

    /**
     * 根据ID预修改（查询）
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void findOneRestById(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        Integer rid = Integer.valueOf(request.getParameter("rid"));

        Restaurant restaurant = restaurantService.FindOneRest(rid);

        //3.存储获取的数据  在视图层中进行显示
        request.setAttribute("restaurant", restaurant);
        request.getRequestDispatcher("/houtai/files/restaurantUpdate.jsp").forward(request, response);
    }

    /**
     * 修改餐厅
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void updateRest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置字符编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 检查请求是否为multipart/form-data类型
        boolean isMultipart = ServletFileUpload.isMultipartContent(request);
        if (!isMultipart) {
            request.setAttribute("error", "请求不是有效的文件上传请求");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }

        // 配置上传参数
        DiskFileItemFactory factory = new DiskFileItemFactory();

        // 设置内存缓冲区，超过后将产生临时文件
        factory.setSizeThreshold(1024 * 1024 * 3); // 3MB

        // 获取ServletContext的临时目录
        File tempDir = (File) getServletContext().getAttribute("javax.servlet.context.tempdir");
        factory.setRepository(tempDir);

        // 创建文件上传处理器
        ServletFileUpload upload = new ServletFileUpload(factory);

        // 设置最大文件上传值
        upload.setFileSizeMax(1024 * 1024 * 10); // 10MB

        // 设置最大请求值 (包含文件和表单数据)
        upload.setSizeMax(1024 * 1024 * 50); // 50MB

        // 初始化餐厅对象
        Restaurant restaurant = new Restaurant();
        String fileName = null;

        try {
            // 解析请求，获取文件项
            List<FileItem> items = upload.parseRequest(request);

            // 处理表单数据
            for (FileItem item : items) {
                if (item.isFormField()) {
                    // 处理普通表单字段
                    String fieldName = item.getFieldName();
                    String fieldValue = item.getString("UTF-8");

                    switch (fieldName) {
                        case "rid":
                            restaurant.setRid(Integer.parseInt(fieldValue));
                            break;
                        case "rname":
                            restaurant.setRname(fieldValue);
                            break;
                        case "rintroduce":
                            restaurant.setRintroduce(fieldValue);
                            break;
                        case "hrimg":
                            // 保存原始图片路径，用于后续判断是否更新图片
                            restaurant.setRimg(fieldValue);
                            break;
                    }
                } else {
                    // 处理文件上传字段
                    if (!item.getName().isEmpty()) {
                        System.out.println("===================="+item.getName());
                        // 获取上传的文件名
                        String originalFileName = item.getName();

                        // 生成唯一文件名，避免冲突
                        String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
                        fileName = UUID.randomUUID().toString() + fileExtension;

                        // 获取上传目录的真实路径
                        String uploadPath = getServletContext().getRealPath("/uploads/restaurants/");

                        // 确保目录存在
                        File uploadDir = new File(uploadPath);
                        if (!uploadDir.exists()) {
                            uploadDir.mkdirs();
                        }

                        // 保存文件
                        File saveFile = new File(uploadPath, fileName);
                        item.write(saveFile);

                        // 设置餐厅图片路径
                        restaurant.setRimg("uploads/restaurants/" + fileName);
                    }
                }
            }

            // 验证必要字段
            if (restaurant.getRid() <= 0 ||
                    restaurant.getRname() == null ||
                    restaurant.getRname().trim().isEmpty()) {

                request.setAttribute("error", "餐厅ID和名称不能为空");
                request.setAttribute("restaurant", restaurant);
                request.getRequestDispatcher("/houtai/files/updateRestaurant.jsp").forward(request, response);
                return;
            }

            // 调用Service层更新餐厅信息
            boolean success = restaurantService.updateRest(restaurant) == 1;

            if (success) {
                // 更新成功，重定向到餐厅列表页面
                response.sendRedirect("RestaurantServlet?flag=queryAllRestaurant");
            } else {
                // 更新失败，返回错误信息
                request.setAttribute("error", "更新餐厅信息失败");
                request.setAttribute("restaurant", restaurant);
                request.getRequestDispatcher("/houtai/files/updateRestaurant.jsp").forward(request, response);
            }

        } catch (FileUploadException e) {
            // 处理文件上传异常
            e.printStackTrace();
            request.setAttribute("error", "文件上传错误: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (Exception e) {
            // 处理其他异常
            e.printStackTrace();
            request.setAttribute("error", "处理请求时发生错误: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    //查询所有餐厅
    public void queryAllRestaurant(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        //首次执行url进行访问时  表示显示的页数为默认的第一页  每页默认显示5条记录
        int index = 1;
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数index  通过请求获取参数对应的value是null
        String sindex = request.getParameter("index");
        if (sindex != null && !"".equals(sindex)) {  //如果不满足该条件 则默认为1   当再次执行时满足条件的话  接收啥转啥
            index = Integer.valueOf(sindex);
        }
//        System.out.println("index="+index);
        //接收客户端传递的另一个数据  页面显示的数量值size
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数size  通过请求获取参数对应的value是null
        String ssize = request.getParameter("size");

        Integer size = 5;  //默认首次显示5条
        if (ssize != null && !"".equals(ssize)) { //如果不满足该条件 则默认为5   当再次执行时满足条件的话  接收啥转啥
            size = Integer.valueOf(ssize);
        }
//        System.out.println("sindex="+sindex);
        //使用分页工具类
        PageBean pageBean = new PageBean();
        pageBean.setIndex(index); // 存储当前的页号
        pageBean.setSize(size); // 存储每页显示的数量

        //接收客户端传递的检索条件值
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数name和参数minScore  通过请求获取参数对应的value都是null
        String rname = request.getParameter("rname");
        if (rname == null || "".equals(rname)) {
            rname = "";
        }
        String rintroduce = request.getParameter("restDes");
        if (rintroduce == null || "".equals(rintroduce)) {
            rintroduce = "";
        }

        //调用业务层
        RestaurantService service = new RestaurantServiceImpl();
        //List<Student> list = service.findAll();
        //按照分页的方式进行处理 查询当前页的数据
        System.out.println("rname=================="+rname);
        System.out.println("rintroduce=================="+rintroduce);
        service.pageQuery(pageBean, rname, rintroduce);  //PageBean类中可以存储查询的数据集合 因此不在此处接收集合数据
        String cid = request.getParameter("cid");
        //那么传递到视图层的数据是通过pageBean对象带过去的
        request.setAttribute("pageBean", pageBean);

//        System.out.println(pageBean.getList());
        CuisineService cuisineService = new CuisineServiceImpl();
        List<CuisineRestaurant> cuisineList = cuisineService.quaryCuiRest();
        request.setAttribute("cuisineList", cuisineList);
        //记住客户端检索的条件
        request.setAttribute("rname", rname);
        request.setAttribute("rintroduce", rintroduce);
        request.getRequestDispatcher("/houtai/files/restaurantList.jsp").forward(request, response);

    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String flag = request.getParameter("flag");

        if ("addRestaurant".equals(flag)) {
            addRestaurant(request, response);
        } else if ("queryAllRestaurant".equals(flag)) {
            // 查询餐厅列表的逻辑
            List<Restaurant> restaurants = restaurantService.findAllRest();
            request.setAttribute("restaurants", restaurants);
            request.getRequestDispatcher("/houtai/files/restaurantList.jsp").forward(request, response);
        }
    }

    public void addRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 检查请求是否为文件上传类型
        boolean isMultipart = ServletFileUpload.isMultipartContent(request);

        if (!isMultipart) {
            request.setAttribute("error", "错误：不是有效的文件上传请求");
            request.getRequestDispatcher("/houtai/files/addRestaurant.jsp").forward(request, response);
            return;
        }

        // 配置文件上传处理
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);

        // 存储表单数据的Map
        Map<String, String> formData = new HashMap<>();
        String imageFileName = null;

        try {
            // 解析请求中的文件和表单字段
            List<FileItem> items = upload.parseRequest(request);

            for (FileItem item : items) {
                if (item.isFormField()) {
                    // 处理普通表单字段
                    String fieldName = item.getFieldName();
                    String fieldValue = item.getString("UTF-8");
                    formData.put(fieldName, fieldValue);
                } else {
                    // 处理文件上传字段
                    String fieldName = item.getFieldName();
                    if ("rimg".equals(fieldName) && !item.getName().isEmpty()) {
                        // 获取文件名
                        String fileName = new File(item.getName()).getName();

                        // 生成唯一文件名（避免冲突）
                        imageFileName = System.currentTimeMillis() + "_" + fileName;

                        // 存储文件的目录
                        String uploadPath = getServletContext().getRealPath("/") + "uploads/restaurants/";
                        File uploadDir = new File(uploadPath);

                        // 如果目录不存在则创建
                        if (!uploadDir.exists()) {
                            uploadDir.mkdirs();
                        }

                        // 保存文件
                        File uploadedFile = new File(uploadPath + imageFileName);
                        item.write(uploadedFile);
                    }
                }
            }

            // 从表单数据创建餐厅对象
            String rname = formData.get("rname");
            String rintroduce = formData.get("rintroduce");

            // 验证必填字段
            if (rname == null || rname.isEmpty()) {
                request.setAttribute("error", "餐厅名称不能为空");
                request.getRequestDispatcher("/houtai/files/addRestaurant.jsp").forward(request, response);
                return;
            }

            // 创建餐厅对象
            Restaurant restaurant = new Restaurant();
            restaurant.setRname(rname);
            restaurant.setRintroduce(rintroduce);
            restaurant.setRimg("uploads/restaurants/" + imageFileName);

            // 保存餐厅信息
            boolean success = restaurantService.addRest(restaurant) == 1;

            if (success) {
                response.sendRedirect("RestaurantServlet?flag=queryAllRestaurant");
            } else {
                request.setAttribute("error", "添加餐厅失败");
                request.getRequestDispatcher("/houtai/files/addRestaurant.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "处理请求时出错: " + e.getMessage());
            request.getRequestDispatcher("/houtai/files/addRestaurant.jsp").forward(request, response);
        }
    }

    public void preUpdate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int rid = Integer.parseInt(request.getParameter("rid"));
        Restaurant restaurant = restaurantService.FindOneRest(rid);
        request.setAttribute("restaurant", restaurant);
        request.getRequestDispatcher("/houtai/files/restaurantUpdate.jsp").forward(request, response);
    }

    public void toAdd(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/houtai/files/restaurantAdd.jsp").forward(request, response);
    }

}
