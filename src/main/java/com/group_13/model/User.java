package com.group_13.model;

public class User {
  private Integer  uid;
  private String  uname;
  private String  upwd;
  private String  adress;
  private String  phone;

    public Integer getUid() {
        return uid;
    }

    public void setUid(Integer uid) {
        this.uid = uid;
    }

    public String getUname() {
        return uname;
    }

    public void setUname(String uname) {
        this.uname = uname;
    }

    public String getUpwd() {
        return upwd;
    }

    public void setUpwd(String upwd) {
        this.upwd = upwd;
    }

    public String getAdress() {
        return adress;
    }

    public void setAdress(String adress) {
        this.adress = adress;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public User() {
    }

    public User(String uname, String upwd, String adress, String phone) {
        this.uname = uname;
        this.upwd = upwd;
        this.adress = adress;
        this.phone = phone;
    }

    public User(Integer uid, String uname, String upwd, String adress, String phone) {
        this.uid = uid;
        this.uname = uname;
        this.upwd = upwd;
        this.adress = adress;
        this.phone = phone;
    }

    @Override
    public String toString() {
        return "User{" +
                "adress='" + adress + '\'' +
                ", uid=" + uid +
                ", uname='" + uname + '\'' +
                ", upwd='" + upwd + '\'' +
                ", phone='" + phone + '\'' +
                '}';
    }
}
