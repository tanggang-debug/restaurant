package com.group_13.service.impl;

import com.group_13.dao.OrderDao;
import com.group_13.model.UserAndOrder;
import com.group_13.service.OrderService;
import com.group_13.util.MyBatisUtil;
import com.group_13.util.PageBean;

import java.util.List;

public class OrderServiceImpl implements OrderService {
//    OrderDao orderDao = new OrderDaoImpl();
    private OrderDao orderDao= MyBatisUtil.getSession().getMapper(OrderDao.class);

    @Override
    public List<UserAndOrder> queryAllOrder() {
        List<UserAndOrder> userAndOrders = orderDao.FindAll();
        return userAndOrders;
    }

    @Override
    public List<UserAndOrder> queryAllOrderByUName(String name) {
        List<UserAndOrder> userAndOrders = orderDao.FindAllByName(name);

        return userAndOrders;

    }

    /**
     * 分页查询
     */
    @Override
    public void pageQuery(PageBean pageBean) {
        //统计总的记录数  因为PageBean类中setTotalCount方法需要总记录数才能实现其他的连锁赋值
        int count = orderDao.getCount();

        System.out.print("ServiceImpl---count="+count);
        pageBean.setTotalCount(count);

        int size = pageBean.getSize();
        int start = pageBean.getStartRow();
        List<UserAndOrder> list = orderDao.findOrdersByPage(start,size);

        //将获取的集合存储在pageBean对象的list属性中
        pageBean.setList(list);
    }

    @Override
    public void pageQuery(PageBean pageBean, String rname) {
        // TODO Auto-generated method stub
        //统计总的记录数 但是绝对不是每次都是21条记录 因为记录数是符合当前条件的
        int count = orderDao.getCountWithCondition(rname);
        pageBean.setTotalCount(count);
        int size = pageBean.getSize();
        int start = pageBean.getStartRow();
        List<UserAndOrder> list = orderDao.findOrdersByPageWithCondition(start, size,rname);
        pageBean.setList(list);
    }

}
