package com.group_13.dao;

import com.group_13.model.Admin;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class AdminDaoTest {
    private AdminDao adminDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        adminDao = session.getMapper(AdminDao.class);
    }

    @Test
    void findOneAdmin() {
        System.out.println(adminDao.findOneAdmin("lisi", "123456"));
    }

    @Test
    void addAdmin() {
        Admin admin = new Admin();
        admin.setAname("迪丽热巴");
        admin.setApwd("123456");
        adminDao.addAdmin(admin);
    }
}