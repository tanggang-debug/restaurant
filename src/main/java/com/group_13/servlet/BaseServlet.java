package com.group_13.servlet;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.lang.reflect.Method;
/**
 * 	不需要进行设置映射路径 不需要被直接访问 进行实例化 
 *	作用就是让其他的Servlet进行继承 所以提供为抽象的
 *	因为所有的XXXServlet都要继承他   那么就要先进入BaseServlet中执行指定的操作
 */
public abstract class BaseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	public static final Logger log = LoggerFactory.getLogger(BaseServlet.class);

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// 设置请求和响应的字符集格式
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		//1.获取请求中传递的数据(其实就是我要执行的方法的名字)
		String methodName = request.getParameter("flag");   //login
//		log.info(methodName);
//		System.out.println(this+"===>"+methodName);
		//2.1获取方法所在的类信息  当前执行的Servlet
		Class clazz = this.getClass();
		try {
			//2.2根据这个方法名在当前执行的Servlet中找到对应的方法
			Method method = clazz.getMethod(methodName, HttpServletRequest.class,HttpServletResponse.class);
			//2.3调用这个方法  进行具体的操作
			method.invoke(this, request,response);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			request.setAttribute("error",e.getMessage());
//			request.getRequestDispatcher("/error.jsp").forward(request, response);
			return;
		}
	}
}
