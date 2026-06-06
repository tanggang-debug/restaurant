package com.group_13.dao;

import com.group_13.model.Restaurant;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface RestaurantDao {

    // 查询所有餐厅
    List<Restaurant> FindAll();

    // 根据餐厅名和餐厅描述查询所有餐厅
    List<Restaurant> FindAllByNameAndDes(@Param("name") String name, @Param("introduce") String introduce);

    // 添加一个餐厅
    void addOne(Restaurant restaurant);

    // 删除餐厅
    void deleteOne(@Param("rid") Integer rid);

    // 预修改餐厅（根据Id查询）
    Restaurant getRestById(@Param("rid") Integer rid);

    // 修改餐厅
    void update(Restaurant restaurant);

    // 统计全部的个数
    int getCount();

    // 分页查询餐厅
    List<Restaurant> findRestaurantsByPage(@Param("start") int start, @Param("size") int size);

    // 按照条件统计个数
    int getCountWithCondition(@Param("rname") String rname, @Param("rintroduce") String rintroduce);

    // 按照指定的条件进行检索数据并且分页显示
    List<Restaurant> findRestaurantsByPageWithCondition(@Param("start") int start,
                                                        @Param("size") int size,
                                                        @Param("rname") String rname,
                                                        @Param("rintroduce") String rintroduce);
}