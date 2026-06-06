package com.group_13.dao;

import com.group_13.model.Restaurant;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.List;

class RestaurantDaoTest {
    private RestaurantDao restaurantDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        restaurantDao = session.getMapper(RestaurantDao.class);
    }
    @Test
    void findAll() {
    }

    @Test
    void findAllByNameAndDes() {
    }

    @Test
    void addOne() {
    }

    @Test
    void deleteOne() {
    }

    @Test
    void getRestById() {
    }

    @Test
    void update() {
    }

    @Test
    void getCountWithCondition() {
    }

    @Test
    void findRestaurantsByPageWithCondition() {
        List<Restaurant> restaurantsByPage = restaurantDao.findRestaurantsByPage(1, 10);
        System.out.println(restaurantsByPage);
    }

    @Test
    void testGetCountWithCondition() {
    }

    @Test
    void testFindRestaurantsByPageWithCondition() {
    }
}