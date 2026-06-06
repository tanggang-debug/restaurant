package com.group_13.model;

public class FoodCR {

	private Integer fid;
	private Integer cid;
	private Integer rid;
	private String fname;
	private Double fprice;
	private String fintroduce;
	private String fimg;
	private String cname;
	private String rname;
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
	
	public Integer getRid() {
		return rid;
	}
	public void setRid(Integer rid) {
		this.rid = rid;
	}
	public String getFname() {
		return fname;
	}
	public void setFname(String fname) {
		this.fname = fname;
	}
	public Double getFprice() {
		return fprice;
	}
	public void setFprice(Double fprice) {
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
	public String getCname() {
		return cname;
	}
	public void setCname(String cname) {
		this.cname = cname;
	}
	public String getRname() {
		return rname;
	}
	public void setRname(String rname) {
		this.rname = rname;
	}
	public FoodCR() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	public FoodCR(Integer fid, Integer cid, Integer rid, String fname, Double fprice, String fintroduce, String fimg,
			String cname, String rname) {
		super();
		this.fid = fid;
		this.cid = cid;
		this.rid = rid;
		this.fname = fname;
		this.fprice = fprice;
		this.fintroduce = fintroduce;
		this.fimg = fimg;
		this.cname = cname;
		this.rname = rname;
	}
	
	public FoodCR(Integer cid, Integer rid, String fname, Double fprice, String fintroduce, String fimg, String cname,
			String rname) {
		super();
		this.cid = cid;
		this.rid = rid;
		this.fname = fname;
		this.fprice = fprice;
		this.fintroduce = fintroduce;
		this.fimg = fimg;
		this.cname = cname;
		this.rname = rname;
	}
	@Override
	public String toString() {
		return "FoodCR [fid=" + fid + ", cid=" + cid + ", rid=" + rid + ", fname=" + fname + ", fprice=" + fprice
				+ ", fintroduce=" + fintroduce + ", fimg=" + fimg + ", cname=" + cname + ", rname=" + rname + "]";
	}
	
	
	
	
}
