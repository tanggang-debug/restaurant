package com.group_13.service.impl;

import com.group_13.dao.UserDao;
import com.group_13.model.User;
import com.group_13.service.UserService;
import com.group_13.util.MyBatisUtil;
import com.group_13.util.PageBean;

import java.util.List;

public class UserServiceImpl implements UserService {

    //创建数据访问层的对象  实现数据获取的操作
//	private UserDao UserDao = new UserDaoImpl();
    private UserDao UserDao = MyBatisUtil.getSession().getMapper(UserDao.class);

    @Override
    public List<User> queryAll() {
        // TODO Auto-generated method stub
        return UserDao.queryAll();
    }

    @Override
    public List<User> queryAll(String uname) {
        // TODO Auto-generated method stub
        return UserDao.queryAllByName(uname);
    }

    /**
     * 分页查询
     */
    @Override
    public void pageQuery(PageBean pageBean, String uname) {
        // TODO Auto-generated method stub
        //统计总的记录数 但是绝对不是每次都是21条记录 因为记录数是符合当前条件的
        int count = UserDao.getCount(uname);
        pageBean.setTotalCount(count);
        int size = pageBean.getSize();
        int start = pageBean.getStartRow();
        List<User> list = UserDao.findUsersByPage(start, size, uname);
        pageBean.setList(list);
    }

    @Override
    public void pageQuery(PageBean pageBean) {
        // TODO Auto-generated method stub

    }

    @Override
    public User login(String account, String pwd) {
        return UserDao.findOne(account, pwd);
    }

    @Override
    public int save(User user) {
        // TODO Auto-generated method stub
        try {
            UserDao.save(user);
            return 1;
        } catch (Exception e) {
            return 0;
        }
    }

    @Override
    public void delete(Integer uid) {
        UserDao.delete(uid);
    }

    @Override
    public User getById(int userId) {
        return UserDao.getById(userId);
    }

    @Override
    public void updateUser(User user) {
        UserDao.updateUser(user);
    }
}
