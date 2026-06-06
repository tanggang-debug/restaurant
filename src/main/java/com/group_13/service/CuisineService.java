package com.group_13.service;

import java.util.List;

import com.group_13.model.Cuisine;
import com.group_13.model.CuisineRestaurant;
import com.group_13.model.Restaurant;
import com.group_13.util.PageBean;

public interface CuisineService {

	int addCuisine(Cuisine cuisine);
	
	List<Restaurant> quaryRestaurant();
	
	List<CuisineRestaurant> quaryCuiRest();
	
	void removeCuisine(Integer cid);
	
	Cuisine findCuisineById(Integer cid);//预修改
	
	int realUpdate(Cuisine cuisine);//真正修改
	
	List<CuisineRestaurant> queryStudent(String cname, Integer rid);//根据菜系名称和餐厅ID查询
	
	List<CuisineRestaurant> queryCuisineByPage(PageBean pageBean, String cname, Integer rid);
}
