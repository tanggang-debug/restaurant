package com.group_13.service;

import com.group_13.model.Admin;

public interface AdminService {

	Admin login(String account, String pwd);
	
	int addAdmin(Admin admin);
}
