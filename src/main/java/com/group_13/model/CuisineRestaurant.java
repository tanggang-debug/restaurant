package com.group_13.model;

public class CuisineRestaurant {

	private Integer cid;
	private String cname;
	
	private Integer rid;
	private String rname;
	private String rimg;
	public Integer getCid() {
		return cid;
	}
	public void setCid(Integer cid) {
		this.cid = cid;
	}
	public String getCname() {
		return cname;
	}
	public void setCname(String cname) {
		this.cname = cname;
	}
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
	public CuisineRestaurant(Integer cid, String cname, Integer rid, String rname, String rimg) {
		super();
		this.cid = cid;
		this.cname = cname;
		this.rid = rid;
		this.rname = rname;
		this.rimg = rimg;
	}
	public CuisineRestaurant(String cname, String rname, String rimg) {
		super();
		this.cname = cname;
		this.rname = rname;
		this.rimg = rimg;
	}
	public CuisineRestaurant() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "CuisineRestaurant [cid=" + cid + ", cname=" + cname + ", rid=" + rid + ", rname=" + rname + ", rimg="
				+ rimg + "]";
	}
	
   
}
