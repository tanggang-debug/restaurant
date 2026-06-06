package com.group_13.model;

public class Car {

	private Integer id;
	private Integer uid;
	private Integer fid;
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
	public Car(Integer id, Integer uid, Integer fid) {
		super();
		this.id = id;
		this.uid = uid;
		this.fid = fid;
	}
	public Car(Integer uid, Integer fid) {
		super();
		this.uid = uid;
		this.fid = fid;
	}
	public Car() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "Car [id=" + id + ", uid=" + uid + ", fid=" + fid + "]";
	}
	
	
	
}
