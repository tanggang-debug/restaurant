package com.group_13.dao;

import com.group_13.model.Admin;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;

public interface AdminDao {

    Admin findOneAdmin(@Param("account") String account, @Param("pwd") String pwd);
    /*添加管理员*/
    @Insert("insert into admin (aname, apwd) VALUES (#{aname}, #{apwd})")
    void addAdmin(Admin admin);
}
