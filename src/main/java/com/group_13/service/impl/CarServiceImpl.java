package com.group_13.service.impl;


import com.group_13.model.Car;
import com.group_13.model.Order;
import com.group_13.model.UserCar;

import java.util.List;

import com.group_13.dao.CarDao;
import com.group_13.service.CarService;
import com.group_13.util.MyBatisUtil;

public class CarServiceImpl implements CarService{

	//创建数据访问层的对象  实现数据获取的操作
//	private CarDao CarDao = new CarDaoImpl();
	private CarDao CarDao= MyBatisUtil.getSession().getMapper(CarDao.class);
	/**
	 * 把菜品添加到购物车里
	 * @param car
	 * @return
	 */
	@Override
	public int addCar(Car car) {
		try {
			CarDao.addCar(car);
			return 1;
		}catch(Exception e) {
			return 0;
		}
		
	}
	/**
	 * 查询当前用户下购物车的信息
	 */
	@Override
	public List<UserCar> queryCarAll(Integer uid) {
		// TODO Auto-generated method stub
		return CarDao.queryCarAll(uid);
	}
	/**
	 * 根据id删除购物车中的菜品
	 */
	@Override
	public int deleteCarByID(Integer id) {
		try {
			CarDao.deleteCarByID(id);
			return 1;
		}catch(Exception e) {
			return 0;
		}
	}
	@Override
	public int addOrder(Order order) {
		try {
			CarDao.addOrder(order);
			return 1;
		}catch(Exception e) {
			return 0;
		}
	}
	/**
	 * 添加订单的同时清空购物车
	 */
	@Override
	public int clearCar(Integer uid) {
		try {
//			for(int i=0;i<fidArr.length;i++) {
//				Integer fid = fidArr[i];
//				CarDao.clearCar(fid);
//			}
			CarDao.clearCar(uid);
			return 1;
		}catch(Exception e) {
			return 0;
		}
	}
	
	
}
