package com.group_13.service;

import com.group_13.model.Restaurant;
import com.group_13.util.PageBean;

import java.util.List;

public interface RestaurantService {

        List<Restaurant> findAllRest();

        List<Restaurant> FindAllRestByNameAndDes( String name ,String introduce );

        Restaurant FindOneRest(Integer rid);

        /**
         * 添加餐馆
         * @param restaurant
         * @return
         */
        int addRest( Restaurant restaurant);

        /**
         * 删除餐馆
         * @param id
         */
        void deleteRest( Integer id);

        /**
         * 修改餐馆
         * @param restaurant
         * @return
         */
        int updateRest(Restaurant restaurant);

        /**
         * 分页查询
         * @param pageBean
         * @param rname
         * @param rintroduce
         */
        void pageQuery(PageBean pageBean, String rname, String rintroduce);
        void pageQuery(PageBean pageBean);

    Restaurant getById(int rid);
}
