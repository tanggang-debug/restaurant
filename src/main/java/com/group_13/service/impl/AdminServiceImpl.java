package com.group_13.service.impl;

import com.group_13.dao.AdminDao;
import com.group_13.model.Admin;
import com.group_13.service.AdminService;
import com.group_13.util.MyBatisUtil;


public class AdminServiceImpl implements AdminService {

	private AdminDao adminDao= MyBatisUtil.getSession().getMapper(AdminDao.class);
	
	@Override
	public Admin login(String account, String pwd) {
		return adminDao.findOneAdmin(account, pwd);
	}

	@Override
	public int addAdmin(Admin admin) {
		try {
			adminDao.addAdmin(admin);
			return 1;
		}catch(RuntimeException ex) {
			return 0;
		}
		
	}

	
}
