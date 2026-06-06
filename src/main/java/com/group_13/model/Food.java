package com.group_13.model;

public class Food {

	private Integer fid;
	private Integer cid;
	private String fname;
	private Double fprice;
	private String fintroduce;
	private String fimg;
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
	public Food() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Food(Integer fid, Integer cid, String fname, Double fprice, String fintroduce, String fimg) {
		super();
		this.fid = fid;
		this.cid = cid;
		this.fname = fname;
		this.fprice = fprice;
		this.fintroduce = fintroduce;
		this.fimg = fimg;
	}
	public Food(Integer cid, String fname, Double fprice, String fintroduce, String fimg) {
		super();
		this.cid = cid;
		this.fname = fname;
		this.fprice = fprice;
		this.fintroduce = fintroduce;
		this.fimg = fimg;
	}
	@Override
	public String toString() {
		return "Food [fid=" + fid + ", cid=" + cid + ", fname=" + fname + ", fprice=" + fprice + ", fintroduce="
				+ fintroduce + ", fimg=" + fimg + "]";
	}
	
	
	
}
