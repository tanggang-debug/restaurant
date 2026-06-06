package com.group_13.dao;

import com.group_13.model.Car;
import com.group_13.model.Order;
import com.group_13.model.UserCar;
import com.group_13.util.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.List;

class CarDaoTest {
    private CarDao carDao;
    SqlSession session = MyBatisUtil.getSession();

    @BeforeEach
    void setUp() {
        carDao = session.getMapper(CarDao.class);
    }
    @Test
    void addCar() {
        Car car = new Car(1,1);
        carDao.addCar(car);
    }

    @Test
    void queryCarAll() {
        List<UserCar> carList = carDao.queryCarAll(1);
        System.out.println(carList);
    }

    @Test
    void deleteCarByID() {
        carDao.deleteCarByID(45);
    }

    @Test
    void addOrder() {
        carDao.addOrder(new Order("2017-10-22",1,1,4242.3));
    }

    @Test
    void clearCar() {
        carDao.clearCar(2);
    }
}