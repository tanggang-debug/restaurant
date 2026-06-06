package com.group_13.dao;

import com.group_13.model.Total;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.List;

class RestaurantShowDaoTest {
    private RestaurantShowDao restaurantShowDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        restaurantShowDao = session.getMapper(RestaurantShowDao.class);
    }
    @Test
    void showAll() {
    }

    @Test
    void select() {
    }

    @Test
    void showMenu() {
        List<Total> totals = restaurantShowDao.showMenu(1);
        System.out.println(totals);
    }

    @Test
    void menuDetail() {
    }

    @Test
    void showFood() {
    }
}