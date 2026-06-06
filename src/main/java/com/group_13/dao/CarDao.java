package com.group_13.dao;

import com.group_13.model.Car;
import com.group_13.model.Order;
import com.group_13.model.UserCar;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface CarDao {
    void addCar(Car car);

    /**
     * 查询当前用户下购物车的信息
     *
     * @param uid
     * @return
     */
    List<UserCar> queryCarAll(@Param("uid") Integer uid);

    /**
     * 根据id删除购物车中的菜品
     *
     * @param id
     */
    void deleteCarByID(@Param("id") Integer id);

    /**
     * 添加订单
     *
     * @param order
     */
    void addOrder(Order order);


    /**
     * 添加订单的同时清空购物车
     *
     * @param uid
     */
    void clearCar(@Param("uid") Integer uid);


}
