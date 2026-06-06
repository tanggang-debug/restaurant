package com.group_13.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.group_13.model.Admin;
import com.group_13.service.AdminService;
import com.group_13.service.impl.AdminServiceImpl;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Servlet implementation class AdminServlet
 */
@WebServlet("/AdminServlet")
public class AdminServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger log = LoggerFactory.getLogger(AdminServlet.class);

    public void login(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        //接收客户端发送的数据  用户的账号和密码
        String account = request.getParameter("aname");
        String password = request.getParameter("apwd");

        //获取系统的验证码 以及  用户输入的验证码
//        String scode = (String) session.getAttribute("randStr");
//        String userCode = request.getParameter("userCode");
//      		System.out.println(scode+"====="+userCode);
        //判断两个验证码是否一致
//        if (!scode.equals(userCode)) {
//            request.setAttribute("error", "验证码错误");
//            request.getRequestDispatcher("/houtai/login.jsp").forward(request, response);
//            return;
//        }
//        System.out.println(account);
        //通过业务层连接数据库  处理接收的数据
        AdminService adminService = new AdminServiceImpl();
        Admin admin = adminService.login(account, password);
        //通过业务层返回的结果判断登录是否成功
//        System.out.println(admin);
        if (admin != null) {
            session.setAttribute("admin", admin);//存储用户
//			request.getRequestDispatcher("/houtai/index.html").forward(request, response);
            response.sendRedirect(request.getContextPath() + "/houtai/index.jsp");//动态的拼接路径
        } else {
            request.setAttribute("error", "账号或密码错误");
            request.getRequestDispatcher("/houtai/login.jsp").forward(request, response);
            return;
        }

    }

    public void logout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // 不涉及接收数据 不涉及业务层 不涉及数据访问层 只是请求中的session进行注销(清除)
        request.getSession().invalidate();
        // 注销之后 需要回到登录页面 不需要数据传递 使用重定向
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    public void add(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		log.info(request.toString());
        String account = request.getParameter("aname");
        String password = request.getParameter("apwd");
        String apwd2 = request.getParameter("apwd2");
        if(apwd2!=null && !apwd2.equals(password)) {
            request.setAttribute("error","两次密码不一致!");
            request.getRequestDispatcher("/houtai/files/error.jsp").forward(request, response);
            return;
        }
        Admin admin = new Admin(account, password);
        AdminService adminService = new AdminServiceImpl();
        int result = adminService.addAdmin(admin);
        String contextPath = request.getContextPath();
        log.info(contextPath);
        if (result > 0) {
            request.setAttribute("message", "新增成功");
            request.setAttribute("url", "/restaurant/houtai/files/success.jsp");
            response.sendRedirect(contextPath + "/houtai/files/success.jsp");
        } else {
            request.setAttribute("error","新增失败!");
            request.getRequestDispatcher("/houtai/files/error.jsp").forward(request, response);
        }
    }
}
