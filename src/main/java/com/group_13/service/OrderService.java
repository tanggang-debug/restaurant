package com.group_13.service;

import com.group_13.model.UserAndOrder;
import com.group_13.util.PageBean;

import java.util.List;

public interface OrderService {
//查询所有订单
    List<UserAndOrder> queryAllOrder();
//根据用户名查询所有订单
    List<UserAndOrder> queryAllOrderByUName(String name);

    /**
     * 分页查询
     * @param pageBean
     * @param uname
     * @param
     */
    void pageQuery(PageBean pageBean, String uname);
    void pageQuery(PageBean pageBean);


}
