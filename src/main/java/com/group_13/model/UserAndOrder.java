package com.group_13.model;

public class UserAndOrder {
    private Integer  uid;
    private String  uname;
    private String  upwd;
    private String  adress;
    private String  phone;
    private Integer oid;
    private String otime;
    private Integer onum;
    private Double ototal;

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

    public Integer getOid() {
        return oid;
    }

    public void setOid(Integer oid) {
        this.oid = oid;
    }

    public String getOtime() {
        return otime;
    }

    public void setOtime(String otime) {
        this.otime = otime;
    }

    public Integer getOnum() {
        return onum;
    }

    public void setOnum(Integer onum) {
        this.onum = onum;
    }

    public Double getOtotal() {
        return ototal;
    }

    public void setOtotal(Double ototal) {
        this.ototal = ototal;
    }

    public UserAndOrder() {
    }

    public UserAndOrder(Integer uid, String uname, String upwd, String adress, String phone, Integer oid, String otime, Integer onum, Double ototal) {
        this.uid = uid;
        this.uname = uname;
        this.upwd = upwd;
        this.adress = adress;
        this.phone = phone;
        this.oid = oid;
        this.otime = otime;
        this.onum = onum;
        this.ototal = ototal;
    }

    @Override
    public String toString() {
        return "UserAndOrder{" +
                "adress='" + adress + '\'' +
                ", uid=" + uid +
                ", uname='" + uname + '\'' +
                ", upwd='" + upwd + '\'' +
                ", phone='" + phone + '\'' +
                ", oid=" + oid +
                ", otime='" + otime + '\'' +
                ", onum=" + onum +
                ", ototal=" + ototal +
                '}';
    }
}
