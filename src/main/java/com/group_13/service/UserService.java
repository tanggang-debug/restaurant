package com.group_13.service;

import java.util.List;

import com.group_13.model.User;
import com.group_13.util.PageBean;

public interface UserService {

	List<User> queryAll();

	List<User> queryAll(String uname);

	
	/**
	 *       分页查询
	 * @param pageBean
	 * @param name
	 * @param minScore
	 */
	void pageQuery(PageBean pageBean, String cname);
	void pageQuery(PageBean pageBean);
	
	
	
	
	//最好方法的名字与业务相关
	
	User login(String account, String pwd);
	
	int save(User user);
	void delete(Integer uid);

	User getById(int userId);

	void updateUser(User user);
}
