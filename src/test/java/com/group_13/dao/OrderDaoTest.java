package com.group_13.dao;

import com.group_13.model.UserAndOrder;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.List;

class OrderDaoTest {
    private OrderDao orderDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        orderDao = session.getMapper(OrderDao.class);
    }
    @Test
    void findAll() {
    }

    @Test
    void findAllByName() {
    }

    @Test
    void getCountWithCondition() {
    }

    @Test
    void findOrdersByPageWithCondition() {
    }

    @Test
    void testGetCountWithCondition() {
    }

    @Test
    void testFindOrdersByPageWithCondition() {
        List<UserAndOrder> ordersByPage = orderDao.findOrdersByPage(0, 3);
        for(UserAndOrder order : ordersByPage) {
            System.out.println(order);
        }
    }
}