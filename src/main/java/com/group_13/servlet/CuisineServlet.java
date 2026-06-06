package com.group_13.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.group_13.model.Cuisine;
import com.group_13.model.CuisineRestaurant;
import com.group_13.model.Restaurant;
import com.group_13.service.CuisineService;
import com.group_13.service.impl.CuisineServiceImpl;
import com.group_13.util.PageBean;


/**
 * Servlet implementation class CuisineServlet
 */
@WebServlet("/CuisineServlet")
public class CuisineServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;

    public void add(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        Integer rid = Integer.valueOf(request.getParameter("rid"));
        Cuisine cuisine = new Cuisine(name, rid);
        CuisineService cuisineService = new CuisineServiceImpl();
        int result = cuisineService.addCuisine(cuisine);
        String contextPath = request.getContextPath();

        if (result > 0) {
//			 request.setAttribute("message","新增成功");
//	         request.setAttribute("url","/houtai/files/success.html");
            response.sendRedirect(contextPath+"/CuisineServlet?flag=findCuisineByPage");
        } else {
            request.setAttribute("message", "新增失败");
            request.setAttribute("url", contextPath+"/houtai/files/cuisineResgister.jsp");
        }
    }

    public void findRestaurant(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CuisineService cuisineService = new CuisineServiceImpl();
        List<Restaurant> restaurantList = cuisineService.quaryRestaurant();
//		 System.out.println(restaurantList);
        request.setAttribute("restList", restaurantList);
        request.getRequestDispatcher("/houtai/files/cuisineRegister.jsp").forward(request, response);
    }

    public void findCuiRest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CuisineService cuisineService = new CuisineServiceImpl();
        List<CuisineRestaurant> cuiRestList = cuisineService.quaryCuiRest();
        request.setAttribute("cuiRestList", cuiRestList);
        request.getRequestDispatcher("/houtai/files/cuisineList.jsp").forward(request, response);
    }

    public void deleteCuisine(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Integer cid = Integer.valueOf(request.getParameter("cid"));
        CuisineService cuisineService = new CuisineServiceImpl();
        cuisineService.removeCuisine(cid);
        response.sendRedirect(request.getContextPath() + "/CuisineServlet?flag=findCuiRest");
    }

    //预修改 (进行回显)
    public void preUpdate(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Integer cid = Integer.valueOf(request.getParameter("cid"));
        CuisineService cuisineService = new CuisineServiceImpl();
        Cuisine cuisine = cuisineService.findCuisineById(cid);
        List<Restaurant> restaurantList = cuisineService.quaryRestaurant();
        request.setAttribute("cui", cuisine);
        request.setAttribute("restList", restaurantList);
        request.getRequestDispatcher("/houtai/files/cuisineUpdate.jsp").forward(request, response);
    }

    public void update(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Integer cid = Integer.valueOf(request.getParameter("cid"));
        String cname = request.getParameter("cname");
        Integer rid = Integer.valueOf(request.getParameter("rid"));
        Cuisine cuisine = new Cuisine(cid, cname, rid);
        CuisineService cuisineService = new CuisineServiceImpl();
//		System.out.println(cuisine);
        int result = cuisineService.realUpdate(cuisine);
//		System.out.println(result);
        if (result > 0) {
            response.sendRedirect(request.getContextPath() + "/CuisineServlet?flag=findCuisineByPage");
        } else {
            request.setAttribute("error", "更新失败");
            request.getRequestDispatcher("/CuisineServlet?flag=preUpdate&cid=" + cid).forward(request, response);
        }
    }

    public void findCuisine(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String cname = request.getParameter("cname");
//		System.out.println(cname);
        String rid = request.getParameter("rid");
//		System.out.println(rid);
        Integer restId = -1;
        if (rid != null && rid != "") {
            restId = Integer.valueOf(rid);
        }
        CuisineService cuisineService = new CuisineServiceImpl();
        List<CuisineRestaurant> cuiRestList = cuisineService.queryStudent(cname, restId);
        List<Restaurant> restList = cuisineService.quaryRestaurant();
//		System.out.println(restList);
//		System.out.println(cuiRestList);
        request.setAttribute("cuiRestList", cuiRestList);
        //System.out.println("rid="+cuiRestList);
        request.setAttribute("restList", restList);
        request.setAttribute("rid", rid);
        request.setAttribute("cname", cname);
        request.setAttribute("restId", restId);
        request.getRequestDispatcher("/houtai/files/cuisineList.jsp").forward(request, response);
    }

    public void findCuisineByPage(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int index = 1;
        String sindex = request.getParameter("index");
        if (sindex != null && !"".equals(sindex)) {
            index = Integer.valueOf(sindex);
        }
//		System.out.println("index="+index);
        String ssize = request.getParameter("size");
        Integer size = 5;  //默认首次显示5条
        if (ssize != null && !"".equals(ssize)) { //如果不满足该条件 则默认为5   当再次执行时满足条件的话  接收啥转啥
            size = Integer.valueOf(ssize);
        }
//		System.out.println("sindex="+sindex);
//		System.out.println("size="+size);
        //使用分页工具类
        PageBean pageBean = new PageBean();
        pageBean.setIndex(index); // 存储当前的页号
        pageBean.setSize(size); // 存储每页显示的数量
        String cname = request.getParameter("cname");
//		System.out.println(cname);
        String rid = request.getParameter("rid");
//		System.out.println(rid);
        Integer restId = -1;
        if (rid != null && rid != "") {
            restId = Integer.valueOf(rid);
        }
        CuisineService cuisineService = new CuisineServiceImpl();
        List<CuisineRestaurant> cuiRestList = cuisineService.queryCuisineByPage(pageBean, cname, restId);
        List<Restaurant> restList = cuisineService.quaryRestaurant();
        cuisineService.queryCuisineByPage(pageBean, cname, restId);
        request.setAttribute("cuiRestList", cuiRestList);
        //System.out.println("rid="+cuiRestList);
        request.setAttribute("pageBean", pageBean);
        request.setAttribute("restList", restList);
        request.setAttribute("rid", rid);
        request.setAttribute("cname", cname);
        request.setAttribute("restId", restId);
        request.getRequestDispatcher("/houtai/files/cuisineList.jsp").forward(request, response);
    }
}
