package com.group_13.dao;

import com.group_13.model.Cuisine;
import com.group_13.model.CuisineRestaurant;
import com.group_13.model.Restaurant;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.List;

class CuisineDaoTest {
    private CuisineDao cuisineDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        cuisineDao = session.getMapper(CuisineDao.class);
    }
    @Test
    void addCuisine() {
        Cuisine cuisine = new Cuisine("沙拉",1);
        cuisineDao.addCuisine(cuisine);
    }

    @Test
    void findAllRestaurant() {
        List<Restaurant> restaurants = cuisineDao.findAllRestaurant();
        System.out.println(restaurants);
    }

    @Test
    void findAllCuiRest() {
        List<CuisineRestaurant> allCuiRest = cuisineDao.findAllCuiRest();
        System.out.println(allCuiRest);
    }

    @Test
    void deleteCuisine() {
    }

    @Test
    void getCuisineById() {
    }

    @Test
    void update() {
    }

    @Test
    void findAll() {
    }

    @Test
    void findAllByPage() {
    }

    @Test
    void getCount() {
    }
}