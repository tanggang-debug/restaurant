package com.group_13.servlet;

import com.group_13.model.UserAndOrder;
import com.group_13.service.OrderService;
import com.group_13.service.impl.OrderServiceImpl;
import com.group_13.util.PageBean;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/OrderServlet")
public class OrderServlet extends BaseServlet {
    OrderService orderService = new OrderServiceImpl();

    /**
     * 查询OrderAndUser返回List集合
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void findAllOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        List<UserAndOrder> userAndOrders = orderService.queryAllOrder();
        //3.存储获取的数据  在视图层中进行显示
        for (int i = 0; i < userAndOrders.size(); i++) {
            if (userAndOrders.get(i).getOid() < 10) {
                String temp = "00" + userAndOrders.get(i).getOid();
            } else if (userAndOrders.get(i).getOid() < 100 && userAndOrders.get(i).getOid() >= 10) {
                String temp = "00" + userAndOrders.get(i).getOid();
            }
        }


        request.setAttribute("userAndOrders", userAndOrders);
        request.getRequestDispatcher("/houtai/files/queryAllOrder.jsp").forward(request, response);
    }

    public void findAllOrderByUname(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String uname = request.getParameter("uname");

        List<UserAndOrder> userAndOrders = orderService.queryAllOrderByUName(uname);

        request.setAttribute("userAndOrders", userAndOrders);
        request.getRequestDispatcher("/houtai/files/queryAllOrder.jsp").forward(request, response);

    }

    //查询所有餐厅
    public void queryAllOrder(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        //首次执行url进行访问时  表示显示的页数为默认的第一页  每页默认显示5条记录
        int index = 1;
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数index  通过请求获取参数对应的value是null
        String sindex = request.getParameter("index");
        if (sindex != null && !"".equals(sindex)) {  //如果不满足该条件 则默认为1   当再次执行时满足条件的话  接收啥转啥
            index = Integer.valueOf(sindex);
        }
//        System.out.println("index=" + index);
        //接收客户端传递的另一个数据  页面显示的数量值size
        //首次执行时 http://127.0.0.1:8080/stumanager0/servlet/ShowServlet
        //url中没有参数size  通过请求获取参数对应的value是null
        String ssize = request.getParameter("size");

        Integer size = 5;  //默认首次显示5条
        if (ssize != null && !"".equals(ssize)) { //如果不满足该条件 则默认为5   当再次执行时满足条件的话  接收啥转啥
            size = Integer.valueOf(ssize);
        }
//        System.out.println("sindex=" + sindex);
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
        OrderService service = new OrderServiceImpl();
        //List<Student> list = service.findAll();
        //按照分页的方式进行处理 查询当前页的数据
        service.pageQuery(pageBean, uname);  //PageBean类中可以存储查询的数据集合 因此不在此处接收集合数据
        //那么传递到视图层的数据是通过pageBean对象带过去的
        request.setAttribute("pageBean", pageBean);

//        System.out.println(pageBean.getList());
        //记住客户端检索的条件
        request.setAttribute("uname", uname);
        request.getRequestDispatcher("/houtai/files/queryAllOrder.jsp").forward(request, response);

    }
}
