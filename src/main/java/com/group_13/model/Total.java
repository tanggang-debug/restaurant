package com.group_13.model;

public class Total {
	
	private int rid;
	private int cid;
	private int fid;
	private String rname;
	private String rimg;
	private String rintroduce;
	private String cname;
	private String fname;
	private double fprice;
	private String fintroduce;
	private String fimg;
	public int getRid() {
		return rid;
	}
	public void setRid(int rid) {
		this.rid = rid;
	}
	public int getCid() {
		return cid;
	}
	public void setCid(int cid) {
		this.cid = cid;
	}
	public int getFid() {
		return fid;
	}
	public void setFid(int fid) {
		this.fid = fid;
	}
	public String getRname() {
		return rname;
	}
	public void setRname(String rname) {
		this.rname = rname;
	}
	public String getRimg() {
		return rimg;
	}
	public void setRimg(String rimg) {
		this.rimg = rimg;
	}
	public String getRintroduce() {
		return rintroduce;
	}
	public void setRintroduce(String rintroduce) {
		this.rintroduce = rintroduce;
	}
	public String getCname() {
		return cname;
	}
	public void setCname(String cname) {
		this.cname = cname;
	}
	public String getFname() {
		return fname;
	}
	public void setFname(String fname) {
		this.fname = fname;
	}
	public double getFprice() {
		return fprice;
	}
	public void setFprice(double fprice) {
		this.fprice = fprice;
	}
	public String getFintroduce() {
		return fintroduce;
	}
	public void setFintroduce(String fintroduce) {
		this.fintroduce = fintroduce;
	}
	public String getFimg() {
		return fimg;
	}
	public void setFimg(String fimg) {
		this.fimg = fimg;
	}
	public Total(int rid, int cid, int fid, String rname, String rimg, String rintroduce, String cname, String fname,
			double fprice, String fintroduce, String fimg) {
		super();
		this.rid = rid;
		this.cid = cid;
		this.fid = fid;
		this.rname = rname;
		this.rimg = rimg;
		this.rintroduce = rintroduce;
		this.cname = cname;
		this.fname = fname;
		this.fprice = fprice;
		this.fintroduce = fintroduce;
		this.fimg = fimg;
	}
	public Total() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "Total [rid=" + rid + ", cid=" + cid + ", fid=" + fid + ", rname=" + rname + ", rimg=" + rimg
				+ ", rintroduce=" + rintroduce + ", cname=" + cname + ", fname=" + fname + ", fprice=" + fprice
				+ ", fintroduce=" + fintroduce + ", fimg=" + fimg + "]";
	}
	
}
