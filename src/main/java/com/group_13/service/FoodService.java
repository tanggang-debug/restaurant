package com.group_13.service;

import java.util.List;

import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.FoodCR;
import com.group_13.model.Restaurant;
import com.group_13.util.PageBean;

public interface FoodService {

	//查询所有的菜品
	List<FoodCR> queryAllFood();
	//添加新的菜品
	int addFood(Food food);
	//查询菜品所属菜系
	//查询菜系所属餐厅
	List<Restaurant> queryAllRestaurant();
	
	List<Cuisine> queryAllCuisine(Integer rid);
	//修改菜品前得预操作
	Food preUpdata(Integer fid);
	//修改菜品
	int updata(Food food);
	/**
	 * //根据菜品名称和菜系名称模糊查询
	 * @param fname
	 * @param cname
	 * @return
	 */
	List<FoodCR> queryByName(String fname, String cname);
	/**
	 * //根据FID删除菜品
	 * @param fid
	 * @return
	 */
	int deleteFood(Integer fid);
	
	/**
	 *       分页查询
	 * @param pageBean
	 * @param name
	 * @param minScore
	 */
	void pageQuery(PageBean pageBean, String fname, int rid);
	void pageQuery(PageBean pageBean);

	

}
