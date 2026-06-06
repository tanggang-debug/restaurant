package com.group_13.model;

public class Cuisine {

	private Integer cid;
	private String cname;
	private Integer rid;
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
	public Cuisine() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Cuisine(Integer cid, String cname, Integer rid) {
		super();
		this.cid = cid;
		this.cname = cname;
		this.rid = rid;
	}
	public Cuisine(String cname, Integer rid) {
		super();
		this.cname = cname;
		this.rid = rid;
	}
	@Override
	public String toString() {
		return "Cuisine [cid=" + cid + ", cname=" + cname + ", rid=" + rid + "]";
	}
	
	
	
}
