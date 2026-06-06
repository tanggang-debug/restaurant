package com.group_13.service;

import java.util.List;

import com.group_13.model.Total;
import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.Restaurant;

public interface RestaurantShowService {

	List<Restaurant> ShowAll();
	List<Restaurant> Select(String search);
	List<Total> showMenu(int rid);
	List<Cuisine> menuDetail(int rid);
	List<Food> showFood(int fid);
}
