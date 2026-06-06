package com.group_13.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.group_13.model.User;
import com.group_13.service.UserService;
import com.group_13.service.impl.UserServiceImpl;
import com.group_13.util.PageBean;


/**
 * Servlet implementation class UserServlet
 */
@WebServlet("/UserServlet")
public class UserServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;

    //查询所有用户信息
//	public void queryAll(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		response.setContentType("text/html;charset=UTF-8");
//		
//		UserService userservice = new UserServiceImpl();
//		List<User> list = userservice.queryAll();
//		request.setAttribute("list", list);
////		for(User u:list) {
//////			System.out.println(u.getUname());
////		}
//		request.getRequestDispatcher("/houtai/files/userList.jsp").forward(request, response);
//		
//	}


    public void queryAll(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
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
        String uname = request.getParameter("uname");
        if (uname == null || "".equals(uname)) {
            uname = "";
        }

        //调用业务层
        UserService userservice = new UserServiceImpl();
        //List<Student> list = service.findAll();
        //按照分页的方式进行处理 查询当前页的数据
        userservice.pageQuery(pageBean, uname);  //PageBean类中可以存储查询的数据集合 因此不在此处接收集合数据
        //那么传递到视图层的数据是通过pageBean对象带过去的
        request.setAttribute("pageBean", pageBean);
        //记住客户端检索的条件
        request.setAttribute("uname", uname);


        //List<User> list = userservice.queryAll();
        //request.setAttribute("list", list);
//		for(User u:list) {
////			System.out.println(u.getUname());
//		}
        request.getRequestDispatcher("/houtai/files/userList.jsp").forward(request, response);

    }


    //根据用户姓名模糊查询
    public void queryByName(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String uname = request.getParameter("uname");
//		System.out.println("uname="+uname);
        UserService userservice = new UserServiceImpl();
        List<User> list = userservice.queryAll(uname);
        request.setAttribute("list", list);
        request.setAttribute("uname", uname);
        for (User u : list) {
//			System.out.println(u.getUname());
        }
        request.getRequestDispatcher("/houtai/files/userList.jsp").forward(request, response);

    }


    public void login(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        //1.接收客户端的数据
        String account = request.getParameter("account");
        String newAccount = account.trim();


        String pwd = request.getParameter("pwd");
////		System.out.println(newAccount);
////		System.out.println(pwd);
		
		/*String account = "zhangsan";
		String pwd= "123456";*/


        //2.连接业务层 将数据发送到业务层  完成与数据访问层的具体操作
        UserService userService = new UserServiceImpl();
        User user = userService.login(newAccount, pwd);
////		System.out.println(user);


        //3.判断返回的结果  根据结果跳转不同的页面
        if (user != null) {
//			System.out.println("name="+user.getUname()+",uid="+user.getUid());
            String uid = String.valueOf(user.getUid());
            Cookie cookie = new Cookie("uid", uid);
            response.addCookie(cookie);
            //跳转主页面    如果想向下传递数据  存储数据（请求中）
            request.setAttribute("user", user);   //KEY-VALUE的形式存储数据
            //请求转发实现跳转       url中的/表示当前项目
            //request.getRequestDispatcher("/restaurant/qiantai/index.html").forward(request, response);
            response.sendRedirect(request.getContextPath() + "/qiantai/login_success.jsp");
        } else {
            request.setAttribute("error","账号或密码错误！");
            //跳转回登录页面    不需要有任何数据进行传递   只是跳转页面
            //重定向实现跳转     url中的/表示当前服务器
            request.getRequestDispatcher("/qiantai/error.jsp").forward(request, response);
        }
    }

    public void register(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // TODO Auto-generated method stub
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        User user = new User();

        String uname = request.getParameter("uname");
        String upwd = request.getParameter("upwd");
        String upwd2 = request.getParameter("upwd2");
        String phone = request.getParameter("phone");
        String adress = request.getParameter("adress");


        int judge = 0;
        user.setUpwd(upwd);
        user.setUname(uname);
        user.setAdress(adress);
        user.setPhone(phone);
        UserService userService = new UserServiceImpl();
        judge = userService.save(user);

        String contextPath = request.getContextPath();

        if (judge == 1) {
            response.sendRedirect(contextPath + "/qiantai/login.jsp");

        } else {
            response.sendRedirect(contextPath + "/qiantai/register.jsp");
        }
    }

    public void delete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        int userId = Integer.parseInt(request.getParameter("uid"));
        UserService userservice = new UserServiceImpl();
        userservice.delete(userId);
        String contextPath = request.getContextPath();
        response.sendRedirect(contextPath + "/UserServlet?flag=queryAll");
    }

    public void edit(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        int userId = Integer.parseInt(request.getParameter("uid"));
        UserService userservice = new UserServiceImpl();
        User user = userservice.getById(userId);
        log.info(String.valueOf(user));
        request.setAttribute("user", user);
        request.getRequestDispatcher("/houtai/files/updateUser.jsp").forward(request, response);
    }

    public void preAdd(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        request.getRequestDispatcher("/qiantai/register.jsp").forward(request, response);
    }

    public void goToIndex(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        request.getRequestDispatcher("/qiantai/index.jsp").forward(request, response);
    }

    public void preLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        request.getRequestDispatcher("/qiantai/login.jsp").forward(request, response);
    }

    public void updateUser(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        int userId = Integer.parseInt(request.getParameter("uid"));
        String uname = request.getParameter("uname");
        String upwd = request.getParameter("upwd");
        String adress = request.getParameter("adress");
        String phone = request.getParameter("phone");
        User user = new User(userId, uname, upwd, adress, phone);
        UserService userservice = new UserServiceImpl();
        userservice.updateUser(user);
        String contextPath = request.getContextPath();
        response.sendRedirect(contextPath + "/UserServlet?flag=queryAll");
    }


}

