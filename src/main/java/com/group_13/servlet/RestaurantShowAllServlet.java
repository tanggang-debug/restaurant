package com.group_13.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.Restaurant;
import com.group_13.model.Total;
import com.group_13.service.RestaurantService;
import com.group_13.service.RestaurantShowService;
import com.group_13.service.impl.RestaurantServiceImpl;
import com.group_13.service.impl.RestaurantShowServiceImpl;



/**
 * Servlet implementation class RestaurantShowAllServlet
 */
@WebServlet("/RestaurantShowAllServlet")
public class RestaurantShowAllServlet extends BaseServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	public void servicee(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
//		Cookie[] cookie =  request.getCookies();
//		System.out.println("name="+cookie[1].getName()+"value="+cookie[1].getValue());
//		for(Cookie c: cookie) {
//			System.out.println("name="+c.getName()+"value="+c.getValue());
//		}
		RestaurantShowService restaurant = new RestaurantShowServiceImpl();
		List<Restaurant> list = restaurant.ShowAll();
		request.setAttribute("list", list);
		//response.sendRedirect("/login.html");
		request.getRequestDispatcher("/qiantai/restaurants.jsp").forward(request, response);
	}
	
	public void select(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		RestaurantShowService restaurant = new RestaurantShowServiceImpl();
		
		String search = request.getParameter("search");
		List<Restaurant> list = restaurant.Select(search);
		request.setAttribute("list", list);
		request.getRequestDispatcher("/qiantai/restaurants.jsp").forward(request, response);
	}
	public void menu(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		RestaurantShowService restaurant = new RestaurantShowServiceImpl();
		
		
		
		String rids = request.getParameter("rid");
		int rid = Integer.parseInt(rids);
		RestaurantService restaurantService = new RestaurantServiceImpl();
		Restaurant restaurant1= restaurantService.getById(rid);
		request.setAttribute("restaurant", restaurant1);
		request.setAttribute("rname", restaurant1.getRname());
		request.setAttribute("rintroduce", restaurant1.getRintroduce());
//		System.out.print(rid);
		List<Total> list = restaurant.showMenu(rid);
		List<Cuisine> foodlist = restaurant.menuDetail(rid);
		request.setAttribute("list", list);
		request.setAttribute("foodlist", foodlist);
		request.getRequestDispatcher("/qiantai/orders.jsp").forward(request, response);
	}
	
	public void food(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		RestaurantShowService restaurant = new RestaurantShowServiceImpl();
		String fids = request.getParameter("fid");
		int fid = Integer.parseInt(fids);
//		System.out.print(fid);
		List<Food> list = restaurant.showFood(fid);
		request.setAttribute("list", list);
		request.getRequestDispatcher("/qiantai/details.jsp").forward(request, response);
	}

}
