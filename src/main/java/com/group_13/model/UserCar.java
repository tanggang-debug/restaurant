package com.group_13.model;

public class UserCar {
	
	private Integer id;
	private Integer uid;
	private Integer fid;
	private Integer cid;
	private String fname;
	private String cname;
	private String fimg;
	private long fnum;
	private double fprice;
	private double total;
	
	
	
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
		this.id = id;
	}
	public Integer getUid() {
		return uid;
	}
	public void setUid(Integer uid) {
		this.uid = uid;
	}
	public Integer getFid() {
		return fid;
	}
	public void setFid(Integer fid) {
		this.fid = fid;
	}
	public Integer getCid() {
		return cid;
	}
	public void setCid(Integer cid) {
		this.cid = cid;
	}
	public String getFname() {
		return fname;
	}
	public void setFname(String fname) {
		this.fname = fname;
	}
	public String getCname() {
		return cname;
	}
	public void setCname(String cname) {
		this.cname = cname;
	}
	public String getFimg() {
		return fimg;
	}
	public void setFimg(String fimg) {
		this.fimg = fimg;
	}
	
	public long getFnum() {
		return fnum;
	}
	public void setFnum(int fnum) {
		this.fnum = fnum;
	}
	public double getFprice() {
		return fprice;
	}
	public void setFprice(double fprice) {
		this.fprice = fprice;
	}
	public double getTotal() {
		return total;
	}
	public void setTotal(double total) {
		this.total = total;
	}
	
	public UserCar() {
		super();
		// TODO Auto-generated constructor stub
	}
	public UserCar(Integer id, Integer uid, Integer fid, Integer cid, String fname, String cname, String fimg,
			long fnum, double fprice, double total) {
		super();
		this.id = id;
		this.uid = uid;
		this.fid = fid;
		this.cid = cid;
		this.fname = fname;
		this.cname = cname;
		this.fimg = fimg;
		this.fnum = fnum;
		this.fprice = fprice;
		this.total = total;
	}
	public UserCar(Integer uid, Integer fid, Integer cid, String fname, String cname, String fimg, long fnum,
			double fprice, double total) {
		super();
		this.uid = uid;
		this.fid = fid;
		this.cid = cid;
		this.fname = fname;
		this.cname = cname;
		this.fimg = fimg;
		this.fnum = fnum;
		this.fprice = fprice;
		this.total = total;
	}
	@Override
	public String toString() {
		return "UserCar [id=" + id + ", uid=" + uid + ", fid=" + fid + ", cid=" + cid + ", fname=" + fname + ", cname="
				+ cname + ", fimg=" + fimg + ", fnum=" + fnum + ", fprice=" + fprice + ", total=" + total + "]";
	}
	
	

	
	
}
