package com.group_13.model;

public class Admin {

    private Integer aid;
    private String aname;
    private String apwd;

    public Integer getAid() {
        return aid;
    }

    public void setAid(Integer aid) {
        this.aid = aid;
    }

    public String getAname() {
        return aname;
    }

    public void setAname(String aname) {
        this.aname = aname;
    }

    public String getApwd() {
        return apwd;
    }

    public void setApwd(String apwd) {
        this.apwd = apwd;
    }

    public Admin(Integer aid, String aname, String apwd) {
        super();
        this.aid = aid;
        this.aname = aname;
        this.apwd = apwd;
    }

    public Admin(String aname, String apwd) {
        super();
        this.aname = aname;
        this.apwd = apwd;
    }

    public Admin() {
        super();
        // TODO Auto-generated constructor stub
    }

    @Override
    public String toString() {
        return "Admin [aid=" + aid + ", aname=" + aname + ", apwd=" + apwd + "]";
    }
}
