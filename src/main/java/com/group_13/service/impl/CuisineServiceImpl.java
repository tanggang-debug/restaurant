package com.group_13.service.impl;

import com.group_13.dao.CuisineDao;
import com.group_13.model.Cuisine;
import com.group_13.model.CuisineRestaurant;
import com.group_13.model.Restaurant;
import com.group_13.service.CuisineService;
import com.group_13.util.MyBatisUtil;
import com.group_13.util.PageBean;

import java.util.List;

public class CuisineServiceImpl implements CuisineService {
	
//	private CuisineDao cuisineDao = new CuisineDaoImpl();
	private CuisineDao cuisineDao= MyBatisUtil.getSession().getMapper(CuisineDao.class);
	@Override
	public int addCuisine(Cuisine cuisine) {
		try {
			cuisineDao.addCuisine(cuisine);
			return 1;
		}catch(RuntimeException ex) {
			return 0;			
		}
	}

	@Override
	public List<Restaurant> quaryRestaurant() {
		return cuisineDao.findAllRestaurant();
	}

	@Override
	public List<CuisineRestaurant> quaryCuiRest() {
		return cuisineDao.findAllCuiRest();
	}

	@Override
	public void removeCuisine(Integer cid) {
		cuisineDao.deleteCuisine(cid);
	}

	@Override
	public Cuisine findCuisineById(Integer cid) {
		return cuisineDao.getCuisineById(cid);
	}

	@Override
	public int realUpdate(Cuisine cuisine) {
		try {
			cuisineDao.update(cuisine);
			return 1;
		}catch(Exception ex) {
			return 0;
		}
	}

	@Override
	public List<CuisineRestaurant> queryStudent(String cname, Integer rid) {
		return cuisineDao.findAll(cname, rid);
	}

	@Override
	public List<CuisineRestaurant> queryCuisineByPage(PageBean pageBean, String cname, Integer rid) {
		int count = cuisineDao.getCount(cname, rid);
		pageBean.setTotalCount(count);
		int size = pageBean.getSize();
		int start = pageBean.getStartRow();
		List<CuisineRestaurant> list = cuisineDao.findAllByPage(start, size, cname, rid);
		pageBean.setList(list);
		return list;
	}

}
