package com.group_13.service.impl;

import com.group_13.dao.RestaurantDao;
import com.group_13.model.Restaurant;
import com.group_13.service.RestaurantService;
import com.group_13.util.MyBatisUtil;
import com.group_13.util.PageBean;

import java.util.List;

public class RestaurantServiceImpl implements RestaurantService {
    //    RestaurantDao restaurantDao =new RestaurantDaoImpl();
    private RestaurantDao restaurantDao = MyBatisUtil.getSession().getMapper(RestaurantDao.class);

    @Override
    public List<Restaurant> findAllRest() {
        List<Restaurant> restaurants = restaurantDao.FindAll();
        return restaurants;
    }

    @Override
    public List<Restaurant> FindAllRestByNameAndDes(String name, String introduce) {
        if(name==null){
            name="";
        }
        if(introduce==null){
            introduce="";
        }
        List<Restaurant> restaurants = restaurantDao.FindAllByNameAndDes(name, introduce);
        return restaurants;
    }

    @Override
    public Restaurant FindOneRest(Integer rid) {
        Restaurant restById = restaurantDao.getRestById(rid);
        return restById;
    }

    @Override
    public int addRest(Restaurant restaurant) {

        try {
            restaurantDao.addOne(restaurant);
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    @Override
    public void deleteRest(Integer id) {
        restaurantDao.deleteOne(id);
    }

    @Override
    public int updateRest(Restaurant restaurant) {
        try {
            restaurantDao.update(restaurant);
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    /**
     * 分页查询
     */
    @Override
    public void pageQuery(PageBean pageBean) {
        //统计总的记录数  因为PageBean类中setTotalCount方法需要总记录数才能实现其他的连锁赋值
        int count = restaurantDao.getCount();
        System.out.print("ServiceImpl---count=" + count);
        pageBean.setTotalCount(count);

        int size = pageBean.getSize();
        int start = pageBean.getStartRow();
        List<Restaurant> list = restaurantDao.findRestaurantsByPage(start, size);
        System.out.println("获取到的list" + list.get(1).getRname());
        //将获取的集合存储在pageBean对象的list属性中
        pageBean.setList(list);
    }

    @Override
    public void pageQuery(PageBean pageBean, String uname, String rintroduce) {
        // TODO Auto-generated method stub
        //统计总的记录数 但是绝对不是每次都是21条记录 因为记录数是符合当前条件的
        int count = restaurantDao.getCountWithCondition(uname, rintroduce);
        pageBean.setTotalCount(count);
        int size = pageBean.getSize();
        int start = pageBean.getStartRow();
        if(uname==null){
            uname="";
        }
        if(rintroduce==null){
            rintroduce="";
        }
        List<Restaurant> list = restaurantDao.findRestaurantsByPageWithCondition(start, size, uname, rintroduce);
        pageBean.setList(list);
    }


    public Restaurant getById(int rid) {
        return restaurantDao.getRestById(rid);
    }
}
