package com.group_13.dao;

import com.group_13.model.User;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

public interface UserDao {
    @Select("select * from user")
    List<User> queryAll();

    @Select("SELECT * FROM user WHERE uname LIKE CONCAT('%', #{uname}, '%')")
    List<User> queryAllByName(String uname);


    //按照条件统计个数
    public int getCount(@Param("uname") String uname);

    //按照指定的条件进行检索数据  并且分页显示
    public List<User> findUsersByPage(@Param("start") int start, @Param("size") int size, @Param("uname") String uname);

    User findOne(@Param("account") String account, @Param("pwd") String pwd);

    void save(User user);

    @Delete("delete from user where uid=#{uid}")
    void delete(@Param("uid") Integer uid);

    @Select("select * from user where uid=#{userId}")
    User getById(@Param("userId") int userId);

    @Update("update user set uid=#{uid},uname=#{uname},upwd=#{upwd},adress=#{adress},phone=#{phone} where uid=#{uid}")
    void updateUser(User user);
}
