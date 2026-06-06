package com.group_13.servlet;

import java.io.File;
import java.io.IOException;
import java.util.Enumeration;
import java.util.List;
import java.util.Objects;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.ProgressListener;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.FoodCR;
import com.group_13.model.Restaurant;
import com.group_13.service.FoodService;
import com.group_13.service.impl.FoodServiceImpl;
import com.group_13.util.PageBean;


/**
 * Servlet implementation class UserServlet
 */
@WebServlet("/FoodServlet")
public class FoodServlet extends BaseServlet {
    private FoodService foodService = new FoodServiceImpl();
    private static final long serialVersionUID = 1L;

//	//查询所有菜品
//	public void queryAllFood(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		response.setContentType("text/html;charset=UTF-8");
//		
//		FoodService foodservice = new FoodServiceImpl();
//		List<FoodCR> flist = foodservice.queryAllFood();
//		request.setAttribute("flist", flist);
////		for(FoodCR f:flist) {
//////			System.out.println(f.getRid());
////		}
//		request.getRequestDispatcher("/houtai/files/foodList.jsp").forward(request, response);
//		
//	}


    //查询所有菜品
    public void queryAllFood(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        //首次执行url进行访问时  表示显示的页数为默认的第一页  每页默认显示5条记录
        int index = 1;
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数index  通过请求获取参数对应的value是null
        String sindex = request.getParameter("index");
        if (sindex != null && !"".equals(sindex)) {  //如果不满足该条件 则默认为1   当再次执行时满足条件的话  接收啥转啥
            index = Integer.valueOf(sindex);
        }
//		System.out.println("index="+index);
        //接收客户端传递的另一个数据  页面显示的数量值size
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数size  通过请求获取参数对应的value是null
        String ssize = request.getParameter("size");
        Integer size = 5;  //默认首次显示5条
        if (ssize != null && !"".equals(ssize)) { //如果不满足该条件 则默认为5   当再次执行时满足条件的话  接收啥转啥
            size = Integer.valueOf(ssize);
        }
//		System.out.println("sindex="+sindex);
        //使用分页工具类
        PageBean pageBean = new PageBean();
        pageBean.setIndex(index); // 存储当前的页号
        pageBean.setSize(size); // 存储每页显示的数量

        //接收客户端传递的检索条件值
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数name和参数minScore  通过请求获取参数对应的value都是null
        String fname = request.getParameter("fname");
        if (fname == null || "".equals(fname)) {
            fname = "";
        }
        int rid;
        String ridString = request.getParameter("rid");
        if(ridString !=null&& !ridString.isEmpty()){
             rid = Integer.parseInt(ridString);
        }else{
            rid=-1;
        }
        String cname = request.getParameter("cname");
        if (cname == null || "".equals(cname)) {
            cname = "";
        }

        //调用业务层
        FoodService service = new FoodServiceImpl();
        //List<Student> list = service.findAll();
        //按照分页的方式进行处理 查询当前页的数据
        service.pageQuery(pageBean, fname, rid);  //PageBean类中可以存储查询的数据集合 因此不在此处接收集合数据
        //那么传递到视图层的数据是通过pageBean对象带过去的
        request.setAttribute("pageBean", pageBean);
        //记住客户端检索的条件
        request.setAttribute("fname", fname);
        request.setAttribute("cname", cname);
        List<Restaurant> restaurantList = foodService.queryAllRestaurant();
        request.setAttribute("restaurantList", restaurantList);
        request.getRequestDispatcher("/houtai/files/foodList.jsp").forward(request, response);

    }


    //查询菜系所属餐厅（菜品的预添加操作）
    public void preQueryRestaurant(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        FoodService foodservice = new FoodServiceImpl();

        Integer rid = Integer.valueOf(request.getParameter("rid"));


        FileItemFactory factory = new DiskFileItemFactory();
        //2.由工厂接口对象创建ServletFileUpload对象实现文件上传的操作
        ServletFileUpload upload = new ServletFileUpload(factory);

        //在解析请求中的数据之前 就指定文件上传的大小上限
        upload.setSizeMax(100 * 1024 * 1024);  //所有文件的总大小  100M
        upload.setFileSizeMax(200 * 1024);    //单个文件的大小  20KB

        //3.由ServletFileUpload对象解析用户发送的请求对象  并将里面的数据进行封装

        //姓名type=text 分数type=text  年龄type=text  图片type=file
        //每一个表单控件对应着一个FileItem对象
        List<FileItem> itemList = null;
        try {
            itemList = upload.parseRequest(request);  //解析时  发现文件大小不符合
        } catch (FileUploadException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/add2.jsp").forward(request, response);
            return;
        }
        String fname = null;
        double fprice = 0.0;
        String fintroduce = null;
        for (int i = 0; i < itemList.size(); i++) {
            /**
             * isFormFiel() 判断是否是普通表单项
             * getFieldName()  获取表单项的名称  name属性的值
             * getSize()  获取内容的大小(单位是字节(B))
             * getContentType()  获取内容的类型(普通表单项没有)
             * getName()    获取上传文件的名称(普通表单项没有)
             * getString()  获取所有表单项的的内容(如果传递参数"UTF-8"可以解决中文乱码问题)
             */
            FileItem item = itemList.get(i);
////			System.out.println(item.isFormField()+":"
//			+item.getFieldName()+":"+item.getSize()+":"
//			+item.getContentType()+":"+item.getName()+":"+item.getString("UTF-8"));
//			String fname = item.getName();
//			String fprice = 
//			String fintroduce = 
            //String fimg = request.getParameter("fimg");

            String fieldName = item.getFieldName();  //name  age  score
            switch (fieldName) {
                case "fname":
                    fname = item.getString("utf-8");
                    break;
                case "fprice":
//				System.out.println(item.getString());
                    if ("".equals(item.getString())) {
                        fprice = 0.0;
                        break;
                    } else {
                        fprice = Double.parseDouble(item.getString());
                        break;
                    }
                case "fintroduce":
                    fintroduce = item.getString("utf-8");
                    break;
            }


        }


//		String fname = request.getParameter("fname");
//		String fprice = request.getParameter("fprice");
//		String fintroduce = request.getParameter("fintroduce");
//		String fimg = request.getParameter("fimg");

        String biao = request.getParameter("biao");
//		System.out.println("fname="+fname);
//		//System.out.println("fname="+fname+",fprice="+fprice+",fintroduce="+fintroduce+",fimg="+fimg);

        List<Restaurant> rlist = foodservice.queryAllRestaurant();
        List<Cuisine> clist = foodservice.queryAllCuisine(rid);
        request.setAttribute("fname", fname);
        request.setAttribute("fprice", fprice);
        request.setAttribute("fintroduce", fintroduce);
        //request.setAttribute("fimg", fimg);

        request.setAttribute("rlist", rlist);
        request.setAttribute("clist", clist);
        request.setAttribute("rid", rid);

        if (biao.equals("true")) {
            request.getRequestDispatcher("FoodServlet?flag=preUpdata").forward(request, response);
        } else {
            request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
        }


    }

    //查询餐厅（菜品的预添加操作）
    public void preQuery(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        FoodService foodservice = new FoodServiceImpl();
        //List<Cuisine> clist = foodservice.queryAllCuisine();
        List<Restaurant> rlist = foodservice.queryAllRestaurant();
        request.setAttribute("rlist", rlist);
        //request.setAttribute("clist", clist);
//		for(Cuisine c:clist) {
////			System.out.println(c.getCname());
//		}

        request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);

    }

//	//添加新的菜品
//	public void addFood(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		response.setContentType("text/html;charset=UTF-8");
//		
//		FoodService foodservice = new FoodServiceImpl();
//		String fname = request.getParameter("fname");
//		Integer cid = Integer.valueOf(request.getParameter("cid"));
//		Double fprice =Double.valueOf(request.getParameter("fprice"));
//		String fintroduce = request.getParameter("fintroduce");
//		String fimg = request.getParameter("fimg");
//		Food food = new Food(cid,fname,fprice,fintroduce,fimg);
////		System.out.println("fimg="+fimg);
//		int result = foodservice.addFood(food);
//		
//		if(result > 0) {
//			request.getRequestDispatcher("/FoodServlet?flag=queryAllFood").forward(request, response);
//		}else {
//			request.setAttribute("error", "添加失败");
//		}
//	}


    //添加新的菜品
//    public void addFood(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        response.setContentType("text/html;charset=UTF-8");
//        FoodService foodservice = new FoodServiceImpl();
//        request.setCharacterEncoding("utf-8");
//        //使用第三方组件 通过IO流实现文件的上传
//        //1-3步骤是固定的
//        //1.创建一个FileItemFactory工厂接口对象
//        FileItemFactory factory = new DiskFileItemFactory();
//        //2.由工厂接口对象创建ServletFileUpload对象实现文件上传的操作
//        ServletFileUpload upload = new ServletFileUpload(factory);
//
//        //在解析请求中的数据之前 就指定文件上传的大小上限
//        upload.setSizeMax(100 * 1024 * 1024);  //所有文件的总大小  100M
//        upload.setFileSizeMax(200 * 1024);    //单个文件的大小  20KB
//
//        //3.由ServletFileUpload对象解析用户发送的请求对象  并将里面的数据进行封装
//
//        //姓名type=text 分数type=text  年龄type=text  图片type=file
//        //每一个表单控件对应着一个FileItem对象
//        List<FileItem> itemList = null;
//        try {
//            itemList = upload.parseRequest(request);  //解析时  发现文件大小不符合
//        } catch (FileUploadException e) {
//            request.setAttribute("error", e.getMessage());
//            request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
//            return;
//        }
//
//        String fname = null;//菜品名称
//        Integer cid = 0;//菜系ID
//        double fprice = 0;
//        String fimg = null;//菜品图片名称对应fimg
//        String fintroduce = null;//菜品介绍
//
//        //String fintroduce = request.getParameter("fintroduce");
//        //Integer cid = Integer.valueOf(request.getParameter("cid"));
//
//        for (int i = 0; i < itemList.size(); i++) {
//            /**
//             * isFormFiel() 判断是否是普通表单项
//             * getFieldName()  获取表单项的名称  name属性的值
//             * getSize()  获取内容的大小(单位是字节(B))
//             * getContentType()  获取内容的类型(普通表单项没有)
//             * getName()    获取上传文件的名称(普通表单项没有)
//             * getString()  获取所有表单项的的内容(如果传递参数"UTF-8"可以解决中文乱码问题)
//             */
//            FileItem item = itemList.get(i);
//////				System.out.println(item.isFormField()+":"
////				+item.getFieldName()+":"+item.getSize()+":"
////				+item.getContentType()+":"+item.getName()+":"+item.getString("UTF-8"));
//
//
//            if (!item.isFormField()) {
//                //判断是哪一个文件表单对象
//                if ("fimg".equals(item.getFieldName())) {
//                    //方式一 : 自定义指定要存储文件的目录(可能磁盘不存在)   Java中只有一个操作文件或目录的类=>File
//                    //File dir = new File("d:/upload");
//
//                    //方式二 : 在当前项目路径下创建upload目录 存储要上传的文件
//                    //获取项目的目录===>真实路径/物理路径
//                    //upload===>逻辑路径  存储上传的文件信息
//                    String realPath = this.getServletContext().getRealPath("/upload");
////						System.out.println("realPath="+realPath);
//                    File dir = new File(realPath);
//                    //将目录与磁盘建立联系
//                    //如果目录不存在则需要进行创建  如果存在则不创建
//                    if (!dir.exists()) {
//                        dir.mkdirs();   //该方法可以将所有不存在的父目录都创建成功
//                    }
//                    //获取上传文件的名称
//                    fimg = item.getName();  //fl.jpg
//                    //限制上传文件的大小
////						long size = item.getSize();
////						if(size > 20*1024) {  //如果大于20KB 则不允许
////							request.setAttribute("error", "超出文件大小的上限,最大20KB");
////							request.getRequestDispatcher("/add.jsp").forward(request, response);
////							return;
////						}
//                    //限制文件的类型   .jpg  .png  .PNG .jpeg  .gif
//                    //获取源文件的扩展名
//                    String suffix = fimg.substring(fimg.lastIndexOf(".")).toLowerCase();
//                    //判断获取的扩展名是否符合上传的规则
//                    if (!(".jpg".equals(suffix) || ".png".equals(suffix) || ".jpeg".equals(suffix) || ".gif".equals(suffix))) {
//                        request.setAttribute("error", "文件类型错误(只允许上传jpg/png.gif/jpeg)");
//                        request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
//                        return;
//                    }
//                    //避免同名文件被覆盖  使用UUID工具类重新命名
//                    fimg = UUID.randomUUID().toString() + suffix;  //64eaf1d2-894c-4770-ae41-b7963dfff205.jpg
//                    //将指定的目录与获取的文件进行关联===>指定文件要上传的位置
//                    File file = new File(dir, fimg);  //该构造方法第一个参数是File类型的目录  第二个参数是String类型的文件
//                    try {
//                        //上传文件
//                        item.write(file);
//                    } catch (Exception e) {
//                        e.printStackTrace();
//                    }
//                    //photoType = item.getContentType();
//                }
//            } else {  //如果当前的FileItem对象不是文件类型的 那么应该是普通表单项
//                //判断是哪一个普通表单项
//                String fieldName = item.getFieldName();  //name  age  score
//                switch (fieldName) {
//                    case "fname":
//                        fname = item.getString("utf-8");
//                        break;
//                    case "cid":
//                        cid = Integer.parseInt(item.getString());
//                        break;
//                    case "fprice":
//                        fprice = Double.parseDouble(item.getString());
//                        break;
//                    case "fintroduce":
//                        fintroduce = item.getString("utf-8");
//                        break;
//                }
//
//            }
//
//
//        }
////			System.out.println("fimg="+fimg);
////			Img img = new Img(realName);
//////			//2.调用业务层
////			imgService imgService = new imgServiceImpl();
////			int n = imgService.save(img);
//        //Food food = new Food();
//
//        Food food = new Food(cid, fname, fprice, fintroduce, fimg);
////			System.out.println("cid="+cid+",fname="+fname+",fprice="+fprice+",fintroduce="+fintroduce+",fimg="+fimg);
////			System.out.println(food.toString());
////			//System.out.println("fimg="+fimg);
//        int result = foodservice.addFood(food);
//        System.out.println("---------------" + food);
//
//        //3.页面跳转
//        if (result != 0) {
////				System.out.println("添加成功");
//            request.getRequestDispatcher("/FoodServlet?flag=queryAllFood").forward(request, response);
//        } else {
//            request.setAttribute("mess", "添加失败!");
//            request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
//        }
//    }

    /**
     * 添加菜品
     */
    public void addFood(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置字符编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 检查请求是否为multipart/form-data类型
        boolean isMultipart = ServletFileUpload.isMultipartContent(request);
        if (!isMultipart) {
            request.setAttribute("error", "请求不是有效的文件上传请求");
            request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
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

        // 初始化菜品对象
        Food food = new Food();
        String imagePath = null;
        boolean hasFileUpload = false;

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
                        case "fname":
                            food.setFname(fieldValue);
                            break;
                        case "cid":
                            food.setCid(Integer.parseInt(fieldValue));
                            break;
                        case "fprice":
                            food.setFprice(Double.parseDouble(fieldValue));
                            break;
                        case "fintroduce":
                            food.setFintroduce(fieldValue);
                            break;
                    }
                } else {
                    // 处理文件上传字段
                    if (!item.getName().isEmpty()) {
                        hasFileUpload = true;

                        // 获取上传的文件名
                        String originalFileName = item.getName();

                        // 生成唯一文件名，避免冲突
                        String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
                        String uniqueFileName = System.currentTimeMillis() + "_" + originalFileName;

                        // 获取上传目录的真实路径
                        String uploadPath = request.getServletContext().getRealPath("/") + "uploads/foods/";

                        // 确保目录存在
                        File uploadDir = new File(uploadPath);
                        if (!uploadDir.exists()) {
                            uploadDir.mkdirs();
                        }

                        // 保存文件
                        File saveFile = new File(uploadPath, uniqueFileName);
                        item.write(saveFile);

                        // 设置菜品图片路径
                        imagePath = "uploads/foods/" + uniqueFileName;
                    }
                }
            }

            // 验证必填字段
            if (food.getFname() == null || food.getFname().isEmpty() ||
                    food.getCid() <= 0 ||
                    food.getFprice() <= 0) {

                request.setAttribute("error", "所有字段均为必填项");
                request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
                return;
            }

            // 设置图片路径（如果有上传）
            food.setFimg(imagePath);

            // 保存到数据库
            foodService.addFood(food);

            // 重定向到菜品列表
            response.sendRedirect("FoodServlet?flag=queryAllFood");

        } catch (FileUploadException e) {
            // 处理文件上传异常
            e.printStackTrace();
            request.setAttribute("error", "文件上传错误: " + e.getMessage());
            request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
        } catch (Exception e) {
            // 处理其他异常
            e.printStackTrace();
            request.setAttribute("error", "添加失败: " + e.getMessage());
            request.getRequestDispatcher("/houtai/files/addFood.jsp").forward(request, response);
        }
    }

    //修改菜品前得预操作，显示所要修改的信息
    public void preUpdata(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        FoodService foodservice = new FoodServiceImpl();
        Integer fid = Integer.valueOf(request.getParameter("fid"));
        Integer rid = Integer.valueOf(request.getParameter("rid"));
        Integer cid = Integer.valueOf(request.getParameter("cid"));
        System.out.println("------------------rid=" + rid);
        Food food = foodservice.preUpdata(fid);
        List<Restaurant> rlist = foodservice.queryAllRestaurant();
        List<Cuisine> clist = foodservice.queryAllCuisine(rid);  //根据当前餐厅的id查询该餐厅的所有菜系 以便进行重新选择
        request.setAttribute("food", food);
        request.setAttribute("rlist", rlist);
        request.setAttribute("clist", clist);
        request.setAttribute("rid", rid);  //回显当前餐厅
        request.setAttribute("cid", cid);  //回显当前菜系
        request.getRequestDispatcher("/houtai/files/foodUpdate.jsp").forward(request, response);

    }

    //update
    //修改菜品
    public void update(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置字符编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 检查请求是否为multipart/form-data类型
        boolean isMultipart = ServletFileUpload.isMultipartContent(request);
        System.out.println("是否为multipart请求: " + isMultipart);

        if (!isMultipart) {
            // 打印请求头用于调试
            printRequestHeaders(request);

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
        System.out.println("临时目录: " + tempDir.getAbsolutePath());
        System.out.println("临时目录可写: " + tempDir.canWrite());

        factory.setRepository(tempDir);

        // 创建文件上传处理器
        ServletFileUpload upload = new ServletFileUpload(factory);

        // 设置最大文件上传值
        upload.setFileSizeMax(1024 * 1024 * 10); // 10MB

        // 设置最大请求值 (包含文件和表单数据)
        upload.setSizeMax(1024 * 1024 * 50); // 50MB

        // 添加文件上传进度监听器 (可选)
        upload.setProgressListener(new ProgressListener() {
            public void update(long pBytesRead, long pContentLength, int pItems) {
                System.out.println("已读取: " + pBytesRead + " 总大小: " + pContentLength);
            }
        });

        // 初始化菜品对象
        Food food = new Food();
        String fileName = null;

        try {
            // 解析请求，获取文件项
            List<FileItem> items = upload.parseRequest(request);
            System.out.println("解析到的表单项数量: " + items.size());

            // 检查请求内容长度
            long contentLength = request.getContentLengthLong();
            System.out.println("请求内容长度: " + contentLength + " 字节");

            if (items.isEmpty()) {
                // 打印请求头和内容长度，帮助诊断问题
                printRequestHeaders(request);
                System.out.println("请求内容长度: " + request.getContentLength());

                request.setAttribute("error", "未检测到表单数据，请检查表单配置");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }

            // 处理表单数据
            for (FileItem item : items) {
                if (item.isFormField()) {
                    // 处理普通表单字段
                    String fieldName = item.getFieldName();
                    String fieldValue = item.getString("UTF-8");

                    System.out.println("表单字段: " + fieldName + " = " + fieldValue);

                    switch (fieldName) {
                        case "fid":
                            food.setFid(Integer.parseInt(fieldValue));
                            break;
                        case "fname":
                            food.setFname(fieldValue);
                            break;
                        case "rid":
                            break;
                        case "cid":
                            food.setCid(Integer.parseInt(fieldValue));
                            break;
                        case "fprice":
                            food.setFprice(Double.parseDouble(fieldValue));
                            break;
                        case "fintroduce":
                            food.setFintroduce(fieldValue);
                            break;
                        case "fimg":
                            // 保存原始图片路径，用于后续判断是否更新图片
                            food.setFimg(fieldValue);
                            break;
                    }
                } else {
                    // 处理文件上传字段
                    System.out.println("文件字段: " + item.getFieldName() + " 文件名: " + item.getName());

                    if (!item.getName().isEmpty()) {
                        // 获取上传的文件名
                        String originalFileName = item.getName();

                        // 生成唯一文件名，避免冲突
                        String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
                        fileName = UUID.randomUUID().toString() + fileExtension;

                        // 获取上传目录的真实路径
                        String uploadPath = getServletContext().getRealPath("/uploads/foods/");

                        // 确保目录存在
                        File uploadDir = new File(uploadPath);
                        if (!uploadDir.exists()) {
                            uploadDir.mkdirs();
                            System.out.println("创建上传目录: " + uploadPath);
                        }

                        // 保存文件
                        File saveFile = new File(uploadPath, fileName);
                        System.out.println("保存文件: " + saveFile.getAbsolutePath());
                        item.write(saveFile);

                        // 设置菜品图片路径
                        food.setFimg("uploads/foods/" + fileName);
                    }
                }
            }

            System.out.println("处理后的菜品对象: " + food);

            // 验证必要字段
            if (food.getFid() <= 0 ||
                    food.getFname() == null ||
                    food.getFname().trim().isEmpty() ||
                    food.getCid() <= 0 ||
                    food.getFprice() <= 0) {

                request.setAttribute("error", "菜品ID、名称、所属餐厅、菜系和价格不能为空");
                request.setAttribute("food", food);
                request.getRequestDispatcher("updateFood.jsp").forward(request, response);
                return;
            }

            // 调用Service层更新菜品信息
            boolean success = foodService.updata(food) == 1;

            if (success) {
                // 更新成功，重定向到菜品列表页面
                response.sendRedirect("FoodServlet?flag=queryAllFood");
            } else {
                // 更新失败，返回错误信息
                request.setAttribute("error", "更新菜品信息失败");
                request.setAttribute("food", food);
                request.getRequestDispatcher("updateFood.jsp").forward(request, response);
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

    // 辅助方法：打印请求头信息
    private void printRequestHeaders(HttpServletRequest request) {
        System.out.println("=== 请求头信息 ===");
        Enumeration<String> headerNames = request.getHeaderNames();
        while (headerNames.hasMoreElements()) {
            String headerName = headerNames.nextElement();
            System.out.println(headerName + ": " + request.getHeader(headerName));
        }
        System.out.println("=== 请求头结束 ===");
    }
    /**
     * //根据菜品名称和菜系名称模糊查询
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void queryByName(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        FoodService foodservice = new FoodServiceImpl();
        String fname = request.getParameter("fname");
        String cname = request.getParameter("cname");
//		//System.out.println("fname="+fname+",cname="+cname);
        List<FoodCR> flist = foodservice.queryByName(fname, cname);
//		for(FoodCR f:flist) {
////			System.out.println(f.toString());
//		}
        request.setAttribute("flist", flist);

        request.setAttribute("fname", fname);
        request.setAttribute("cname", cname);
        List<Restaurant> restaurantList = foodService.queryAllRestaurant();
        request.setAttribute("restaurantList", restaurantList);
        request.getRequestDispatcher("/houtai/files/foodList.jsp").forward(request, response);


    }

    /**
     * //deleteFood根据FID删除菜品
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void deleteFood(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        FoodService foodservice = new FoodServiceImpl();
        Integer fid = Integer.valueOf(request.getParameter("fid"));
//		System.out.println("fid="+fid);
        int result = foodservice.deleteFood(fid);
        //int result = 1;
        if (result > 0) {
            response.sendRedirect("FoodServlet?flag=queryAllFood");
        }

    }


}
