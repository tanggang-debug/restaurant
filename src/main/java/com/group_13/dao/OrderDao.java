package com.group_13.dao;

import com.group_13.model.UserAndOrder;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface OrderDao {
    //查询所有订单
    List<UserAndOrder> FindAll();

    //根据用户名查询所有订单
    List<UserAndOrder> FindAllByName(@Param("name") String name);

    //统计全部的个数
    public int getCount();

    public List<UserAndOrder> findOrdersByPage(@Param("start") int start, @Param("size") int size);

    //按照条件统计个数
    public int getCountWithCondition(@Param("uname") String uname);

    //按照指定的条件进行检索数据  并且分页显示
    public List<UserAndOrder> findOrdersByPageWithCondition(@Param("start") int start, @Param("size") int size, @Param("uname") String uname);
}
