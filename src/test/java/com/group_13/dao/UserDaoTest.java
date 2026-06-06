package com.group_13.dao;

import com.group_13.model.User;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.List;

class UserDaoTest {
    private UserDao userDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        userDao = session.getMapper(UserDao.class);
    }
    @Test
    void queryAllByNameByName() {
        List<User> users = userDao.queryAll();
        System.out.println(users);
    }

    @Test
    void testQueryAllByNameByName() {
        List<User> list = userDao.queryAllByName("张三");
        System.out.println(list);
    }

    @Test
    void getCount() {
    }

    @Test
    void findUsersByPage() {
        List<User> usersByPage = userDao.findUsersByPage(0, 3, "");
        System.out.println(usersByPage);
    }

    @Test
    void findOne() {
    }

    @Test
    void save() {
        userDao.save(new User());
    }
}