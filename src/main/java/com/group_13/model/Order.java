package com.group_13.model;

public class Order {

	private Integer oid;
	private String otime;
	private Integer uid;
	private Integer onum;
	private Double ototal;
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
	public Integer getUid() {
		return uid;
	}
	public void setUid(Integer uid) {
		this.uid = uid;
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
	public Order() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Order(Integer oid, String otime, Integer uid, Integer onum, Double ototal) {
		super();
		this.oid = oid;
		this.otime = otime;
		this.uid = uid;
		this.onum = onum;
		this.ototal = ototal;
	}
	public Order(String otime, Integer uid, Integer onum, Double ototal) {
		super();
		this.otime = otime;
		this.uid = uid;
		this.onum = onum;
		this.ototal = ototal;
	}
	@Override
	public String toString() {
		return "Order [oid=" + oid + ", otime=" + otime + ", uid=" + uid + ", onum=" + onum + ", ototal=" + ototal
				+ "]";
	}
	
	
	
}
