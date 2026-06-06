package com.group_13.dao;

import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.FoodCR;
import com.group_13.model.Restaurant;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface FoodDao {

    //查询所有的菜品
    List<FoodCR> queryAllFood();

    //添加新的菜品
    void addFood(Food food);

    //查询菜品所属菜系
    //查询菜系所属餐厅
    List<Restaurant> queryAllRestaurant();

    List<Cuisine> queryAllCuisine(@Param("rid") Integer rid);

    //修改菜品前得预操作
    Food preUpdata(@Param("fid") Integer fid);

    //修改菜品
    void updata(Food food);

    /**
     * //根据菜品名称和菜系名称模糊查询
     *
     * @param fname
     * @param cname
     * @return
     */
    List<FoodCR> queryByName(@Param("fname") String fname, @Param("cname") String cname);

    /**
     * //根据FID删除菜品
     *
     * @param fid
     */
    void deleteFood(@Param("fid") Integer fid);


    //统计全部的个数
    public int getCount();

    public List<FoodCR> findFoodsByPage(@Param("start") int start, @Param("size") int size);

    //按照条件统计个数
    public int getCountWithCondition(@Param("fname") String fname, @Param("rid") int rid);

    //按照指定的条件进行检索数据  并且分页显示
    public List<FoodCR> findFoodsByPageWithCondition(@Param("start") int start, @Param("size") int size, @Param("fname") String fname, @Param("rid") int rid);

}
