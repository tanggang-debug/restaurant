package com.group_13.service;

import java.util.List;

import com.group_13.model.Car;
import com.group_13.model.Order;
import com.group_13.model.UserCar;

public interface CarService {

	/**
	 * 把菜品添加到购物车里
	 * @param car
	 * @return
	 */
	int addCar(Car car);

	/**
	 * 查询当前用户下购物车的信息
	 * @param uid
	 * @return
	 */
	List<UserCar> queryCarAll(Integer uid);

	/**
	 * 根据id删除购物车中的菜品
	 * @param id
	 * @return
	 */
	int deleteCarByID(Integer id);

	/**
	 * 添加订单
	 * @param order
	 * @return
	 */
	int addOrder(Order order);

	/**
	 * 添加订单的同时清空购物车
	 * @param fidArr
	 * @return
	 */
	int clearCar(Integer uid);

	
}
