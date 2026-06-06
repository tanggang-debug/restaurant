package com.group_13.service.impl;

import com.group_13.dao.FoodDao;
import com.group_13.model.Cuisine;
import com.group_13.model.Food;
import com.group_13.model.FoodCR;
import com.group_13.model.Restaurant;
import com.group_13.service.FoodService;
import com.group_13.util.MyBatisUtil;
import com.group_13.util.PageBean;

import java.util.List;

public class FoodServiceImpl implements FoodService{

	//创建数据访问层的对象  实现数据获取的操作
//	private FoodDao FoodDao = new FoodDaoImpl();
	private FoodDao FoodDao= MyBatisUtil.getSession().getMapper(FoodDao.class);

	@Override
	public List<FoodCR> queryAllFood() {
		// TODO Auto-generated method stub
		return FoodDao.queryAllFood();
	}
	
	//添加新的菜品
	@Override
	public int addFood(Food food) {
		try {
			FoodDao.addFood(food);
			return 1;
		}catch(Exception e) {
			return 0;
		}
	}
	//查询菜品所属菜系
	
	//查询菜系所属餐厅
	@Override
	public List<Restaurant> queryAllRestaurant() {
		// TODO Auto-generated method stub
		return FoodDao.queryAllRestaurant();
	}

	@Override
	public List<Cuisine> queryAllCuisine(Integer rid) {
		// TODO Auto-generated method stub
		return FoodDao.queryAllCuisine(rid);
	}

	//修改菜品前得预操作
	@Override
	public Food preUpdata(Integer fid) {
		// TODO Auto-generated method stub
		return FoodDao.preUpdata(fid);
	}
	//修改菜品
	@Override
	public int updata(Food food) {
		try {
			FoodDao.updata(food);
			return 1;
		}catch(Exception e) {
			return 0;
		}
	}

	/**
	 * //根据菜品名称和菜系名称模糊查询
	 */
	@Override
	public List<FoodCR> queryByName(String fname, String cname) {
		// TODO Auto-generated method stub
		return FoodDao.queryByName(fname,cname);
	}

	/**
	 * //根据FID删除菜品
	 */
	@Override
	public int deleteFood(Integer fid) {
		try {
			FoodDao.deleteFood(fid);
			return 1;
		}catch(Exception e) {
			return 0;
		}
	}

	@Override
	public void pageQuery(PageBean pageBean) {
		//统计总的记录数  因为PageBean类中setTotalCount方法需要总记录数才能实现其他的连锁赋值
		int count = FoodDao.getCount();
		System.out.print("ServiceImpl---count="+count);
		pageBean.setTotalCount(count);
		
		int size = pageBean.getSize();
		int start = pageBean.getStartRow();
		List<FoodCR> list = FoodDao.findFoodsByPage(start,size);
		//将获取的集合存储在pageBean对象的list属性中
		pageBean.setList(list);
	}
	
	/**
	 * 分页查询
	 */
	@Override
	public void pageQuery(PageBean pageBean, String fname, int rid) {
		// TODO Auto-generated method stub
		//统计总的记录数 但是绝对不是每次都是21条记录 因为记录数是符合当前条件的
		int count = FoodDao.getCountWithCondition(fname,rid);
		pageBean.setTotalCount(count);
		int size = pageBean.getSize();
		int start = pageBean.getStartRow();
		List<FoodCR> list = FoodDao.findFoodsByPageWithCondition(start, size,fname,rid);
		pageBean.setList(list);
	}
	
	

}
