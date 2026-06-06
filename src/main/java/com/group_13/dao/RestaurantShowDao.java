package com.group_13.dao;

import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.Restaurant;
import com.group_13.model.Total;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface RestaurantShowDao {

    List<Restaurant> showAll();

    List<Restaurant> select(@Param("search") String search);

    List<Total> showMenu(@Param("rid") int rid);

    List<Cuisine> menuDetail(@Param("rid") int rid);

    List<Food> showFood(@Param("fid") int fid);
}