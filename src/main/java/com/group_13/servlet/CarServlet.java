package com.group_13.servlet;

import java.io.IOException;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.group_13.model.Car;
import com.group_13.model.Order;
import com.group_13.model.User;
import com.group_13.model.UserCar;
import com.group_13.service.CarService;
import com.group_13.service.impl.CarServiceImpl;
import com.group_13.service.impl.UserServiceImpl;

/**
 * Servlet implementation class CarServlet
 */
@WebServlet("/CarServlet")
public class CarServlet extends BaseServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * 把菜品添加到购物车里
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	public void addCar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		Cookie[] cookie =  request.getCookies();
//		System.out.println("name0="+cookie[0].getName()+"value0="+cookie[0].getValue());
//		System.out.println("name1="+cookie[1].getName()+"value1="+cookie[1].getValue());
		Integer uid = 0;
		for(Cookie c: cookie) {
//			System.out.println("name="+c.getName()+"value="+c.getValue());
			if("uid".equals(c.getName())) {
//				System.out.println(true+"====="+c.getValue());
				uid = Integer.valueOf(c.getValue());
			}
		}
		String contextPath = request.getContextPath();
		if(uid==0){
			response.sendRedirect(contextPath+"/qiantai/login_required.jsp");
			return;
		}
		UserServiceImpl userService = new UserServiceImpl();
		User byId = userService.getById(uid);
		if(byId==null){
			response.sendRedirect(contextPath+"/qiantai/login_required.jsp");
			return;
		}
		//Integer uid = Integer.valueOf(cookie[1].getValue());
		
		String a = request.getParameter("a");
		//System.out.println("a="+a);
		Integer fid = Integer.valueOf(request.getParameter("fid"));
//		System.out.println("uid="+uid+",fid="+fid);
		CarService carService = new CarServiceImpl();
		Car car  = new Car(uid,fid);
		//System.out.println("car="+car.toString());
		int result = carService.addCar(car);
		//int result =1;
		if(result>0) {
//			if("details".equals(a)) {
//				request.setAttribute("success", "添加成功");
//				request.getRequestDispatcher("RestaurantShowAllServlet?flag=food&fid="+fid).forward(request, response);
//			}
			response.sendRedirect(contextPath+"/qiantai/addSuccess.jsp");
		}else {
			response.sendRedirect(contextPath+"/qiantai/addError.jsp");
		}
//		
//		System.out.println("name="+cookie[1].getName()+"value="+cookie[1].getValue());
//		for(Cookie c: cookie) {
//			System.out.println("name="+c.getName()+"value="+c.getValue());
//		}
	}
	
	/**
	 *  查询当前用户下购物车的信息
	 * @param request
	 * @param response
	 * @throws ServletException
	 * @throws IOException
	 */
	public void queryCarAll(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		Cookie[] cookie =  request.getCookies();
//		System.out.println("name="+cookie[1].getName()+"value="+cookie[1].getValue());
		Integer uid=0;
		for(Cookie c: cookie) {
//			System.out.println("name="+c.getName()+"value="+c.getValue());
			if("uid".equals(c.getName())) {
//				System.out.println(true+"====="+c.getValue());
				uid = Integer.valueOf(c.getValue());
			}
		}
		String contextPath = request.getContextPath();
		if(uid==0){
			response.sendRedirect(contextPath+"/qiantai/login_required.jsp");
			return;
		}
		UserServiceImpl userService = new UserServiceImpl();
		User byId = userService.getById(uid);
		if(byId==null){
			response.sendRedirect(contextPath+"/qiantai/login_required.jsp");
			return;
		}
		//Integer uid = Integer.valueOf(cookie[1].getValue());//获取当前用户的uid
		CarService carService = new CarServiceImpl();
//		System.out.println("uid="+uid);
		List<UserCar> ucList = carService.queryCarAll(uid);
		
		if(ucList != null) {
			
		}
		request.setAttribute("ucList", ucList);
//		for(UserCar uc: ucList) {
//			System.out.println(uc.toString());
//		}
		
		
		request.getRequestDispatcher("/qiantai/checkout.jsp").forward(request, response);
		
	}
	
	/**
	 * 根据id删除购物车中的菜品
	 * @param request
	 * @param response
	 * @throws ServletException
	 * @throws IOException
	 */
	public void deleteCarByID(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		
		Integer id = Integer.valueOf(request.getParameter("id"));
		
		System.out.println("id========================"+id);
		CarService carService = new CarServiceImpl();
		int result = carService.deleteCarByID(id);
		if(result>0) {
			request.getRequestDispatcher("CarServlet?flag=queryCarAll").forward(request, response);
		}else {
			request.setAttribute("error", "删除失败");
			request.getRequestDispatcher("CarServlet?flag=queryCarAll").forward(request, response);
		}
		//request.getRequestDispatcher("CarServlet?flag=queryCarAll").forward(request, response);
		
	}

	/**
	 * 添加订单信息，并且清空购物车里面的商品
	 * @param request
	 * @param response
	 * @throws ServletException
	 * @throws IOException
	 */
	public void addOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		
		Cookie[] cookie =  request.getCookies();
//		System.out.println("name="+cookie[1].getName()+"value="+cookie[1].getValue());
		Integer uid=0;
		for(Cookie c: cookie) {
//			System.out.println("name="+c.getName()+"value="+c.getValue());
			if("uid".equals(c.getName())) {
//				System.out.println(true+"====="+c.getValue());
				uid = Integer.valueOf(c.getValue());
			}
		}
		
		Double  ototal = Double.valueOf(request.getParameter("ototal"));
		Integer  onum = Integer.valueOf(request.getParameter("onum"));
		
		String arr[] = request.getParameterValues("arrFid");
//		System.out.println(arr[0]);

		String[] strArr= arr[0].split(",");
		Integer[] fidArr = new Integer[strArr.length];
		
		for (int i = 0; i < strArr.length; i++) {
            int number = Integer.parseInt(strArr[i]);
            fidArr[i] = number;
        }
		
		Date date = new Date(System.currentTimeMillis());  //当前时间
		DateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
		String otime = df.format(date);
//		System.out.println("ototal="+ototal+",onum="+onum+",otime="+otime+",uid="+uid);
		Order order = new Order(otime,uid,onum,ototal);
		CarService carService = new CarServiceImpl();
		String contextPath = request.getContextPath();
		int result1 = carService.addOrder(order);
		int result2 = carService.clearCar(uid);
		response.sendRedirect(contextPath+"/qiantai/success.jsp");
		if(result1 > 0 && result2 > 0) {
			response.sendRedirect(contextPath+"/qiantai/success.jsp");
		}else {
			response.sendRedirect(contextPath+"/CarServlet?flag=queryCarAll");
			//request.getRequestDispatcher("CarServlet?flag=queryCarAll").forward(request, response);
		}
		//request.getRequestDispatcher("CarServlet?flag=queryCarAll").forward(request, response);
		
	}
	

}
