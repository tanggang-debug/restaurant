package com.group_13.service.impl;

import com.group_13.dao.RestaurantShowDao;
import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.Restaurant;
import com.group_13.model.Total;
import com.group_13.service.RestaurantShowService;
import com.group_13.util.MyBatisUtil;

import java.util.List;

public class RestaurantShowServiceImpl implements RestaurantShowService {

	
//	RestaurantShowDao restaurant = new RestaurantShowDaoImpl();
	private RestaurantShowDao restaurant= MyBatisUtil.getSession().getMapper(RestaurantShowDao.class);

	@Override
	
	
	public List<Restaurant> ShowAll() {
		// TODO Auto-generated method stub
		return restaurant.showAll();
	}
	@Override
	public List<Restaurant> Select(String search) {
		// TODO Auto-generated method stub
		return restaurant.select(search);
	}
	@Override
	public List<Total> showMenu(int rid) {
		// TODO Auto-generated method stub
		
		try {
			return restaurant.showMenu(rid);
		}catch(Exception e) {
			return null;
		}
	}
	@Override
	public List<Cuisine> menuDetail(int rid) {
		// TODO Auto-generated method stub
		try {
			return restaurant.menuDetail(rid);
		}catch(Exception e) {
			return null;
		}

		
	}
	@Override
	public List<Food> showFood(int fid) {
		// TODO Auto-generated method stub
		return restaurant.showFood(fid);
	}

}
