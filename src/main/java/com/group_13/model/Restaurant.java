package com.group_13.model;

public class Restaurant {

	private Integer rid;
	private String rname;
	private String rimg;
	private String rintroduce;
	public Integer getRid() {
		return rid;
	}
	public void setRid(Integer rid) {
		this.rid = rid;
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
	public Restaurant() {
		super();
		// TODO Auto-generated constructor stub
	}
	public String getRintroduce() {
		return rintroduce;
	}
	public void setRintroduce(String rintroduce) {
		this.rintroduce = rintroduce;
	}
	public Restaurant(Integer rid, String rname, String rimg, String rintroduce) {
		super();
		this.rid = rid;
		this.rname = rname;
		this.rimg = rimg;
		this.rintroduce = rintroduce;
	}
	public Restaurant(String rname, String rimg, String rintroduce) {
		super();
		this.rname = rname;
		this.rimg = rimg;
		this.rintroduce = rintroduce;
	}
	@Override
	public String toString() {
		return "Restaurant [rid=" + rid + ", rname=" + rname + ", rimg=" + rimg + ", rintroduce=" + rintroduce + "]";
	}
	
	
	
	
}
