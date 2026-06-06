package com.group_13.util;

import java.util.List;

/**
 * 分页的三个基本属性
 * 1.每页几条记录size  可以有默认值5
 * 2.当前页号  index    可以有默认值1
 * 3.记录总数totalCount：不可能有默认值，需要查询数据库获取真正的记录总数
 * 4.一共多少页 ：totalPageCount = totalCount/size+1
 * 5.上一页   index-1 当前页是第一页 ? 1:上一页
 * 6.下一页   index+1 当前页是最后一页 ? 最后一页:下一页
 * 
 * 扩展
 * 分页Bean还可以放要查询的数据  protected List<T> list;
 * 分页Bean还可以放页码列表     [1]  2  3  4  5   private int[] numbers;
 * 
 */
public class PageBean<T> {
	private int size = 5;	//每页显示的记录个数
	private int index = 1;	//当前页号
	private int totalPageCount = 1;//总页数     5
	private int totalCount = 0;//记录的总数     21
	
	private int[] numbers; //展示页数的集合
	protected List<T> list;//显示到页面的数据集

	/**
	 * 得到开始记录的索引
	 */
	public int getStartRow() {
		return (index - 1) * size;
	}

	/**
	 * 得到结束记录的索引
	 */
	public int getEndRow() {
		return index * size;
	}

	/**
	 * 获取每页显示记录的个数
	 */
	public int getSize() {		
		return size;
	}

	/**
	 * 设置每页显示记录的个数
	 */
	public void setSize(int size) {
		if (size > 0) {
			this.size = size;
		}
	}
	/**
	 * 获取当前页的编号
	 */
	public int getIndex() {
		if (totalPageCount == 0) {
			return 0;
		}
		return index;
	}

	/**
	 * 设置当前页的编号
	 */
	public void setIndex(int index) {
		if (index > 0) {
			this.index = index;
		}
	}

	/**
	 * 获取数据表中的总记录个数
	 */
	public int getTotalCount() {
		return totalCount;
	}

	/**
	 * 只需要调用这个方法就可以
	 * @param totalCount 从数据表中查询的总记录数
	 */
	public void setTotalCount(int totalCount) {  
		if (totalCount >= 0) {
			this.totalCount = totalCount;
			setTotalPageCountByRs();//根据总记录数计算总页数
		}
	}

	/**
	 * 获取总页数值
	 */
	public int getTotalPageCount() {
		return this.totalPageCount;
	}
	/**
	 * 根据总记录数计算总页数
	 * 20---->4
	 * 23---->5
	 */
	private void setTotalPageCountByRs() {
		if (this.size > 0 && this.totalCount > 0 && this.totalCount % this.size == 0) {
			this.totalPageCount = this.totalCount / this.size;
		} else if (this.size > 0 && this.totalCount > 0 && this.totalCount % this.size > 0) {
			this.totalPageCount = (this.totalCount / this.size) + 1;
		} else {
			this.totalPageCount = 0;
		}
		setNumbers(totalPageCount);//设置展示页数的集合
	}

	/**
	 * 获取显示页数的集合
	 */
	public int[] getNumbers() {
		return numbers;
	}
	
	/**
	 * 根据总页数计算页面中显示的页数集合
	 * 默认显示10个页码
	 * 41  42  43  44  [45]  46  47  48  49  50
	 * 1  2  3  [4]  5  6  7  8  9  10
	 * @param totalPageCount 总页数
	 */
	public void setNumbers(int totalPageCount) {
		if(totalPageCount>0){
			//设置视图层中要显示的页数集合的长度
			int[] numbers = new int[totalPageCount>10?10:totalPageCount];
			int k =0;
			for(int i = 0;i < totalPageCount;i++){
				//保证当前页为集合的中间页数
				if((i >= index-(numbers.length/2+1) || i >= totalPageCount-numbers.length) && k<numbers.length){
					numbers[k] = i+1;
					k++;
				}else if(k>=numbers.length){
					break;
				}				
			}
			this.numbers = numbers;
		}
	}
	
	public void setNumbers(int[] numbers) {
		this.numbers = numbers;
	}

	public List<T> getList() {
		return list;
	}

	public void setList(List<T> list) {
		this.list = list;
	}

}
