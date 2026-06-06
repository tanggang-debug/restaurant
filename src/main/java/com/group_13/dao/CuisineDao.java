package com.group_13.dao;

import com.group_13.model.Cuisine;
import com.group_13.model.CuisineRestaurant;
import com.group_13.model.Restaurant;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface CuisineDao {

    void addCuisine(Cuisine cuisine);

    List<Restaurant> findAllRestaurant();

    List<CuisineRestaurant> findAllCuiRest();

    void deleteCuisine(@Param("cid") Integer cid);

    Cuisine getCuisineById(@Param("cid") Integer cid);//预修改

    void update(Cuisine cuisine);//真正修改

    List<CuisineRestaurant> findAll(@Param("cname") String cname, @Param("rid") Integer rid);//根据菜系，餐厅ID查询

    List<CuisineRestaurant> findAllByPage(@Param("start") int start, @Param("size") int size, @Param("cname") String cname, @Param("rid") Integer rid);//按照指定的条件进行检索数据，并分页显示

    int getCount(@Param("cname") String cname, @Param("rid") Integer rid);
}
