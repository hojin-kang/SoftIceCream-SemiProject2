package com.softicecream.bbs;

import java.sql.*;

public class BbsDTO {
   
   private int bnum;
   private int bridx;
   private String title;
   private String content;
   private Date writedate;
   private int readnum;
   private int rnum;
   private String dname;
   private String name;
   private String grade;
   private String item;
   private String price;
   private String type;
   private Date stadate;
   private Date enddate;
   private int eidx;
   private String pstatus;
   private Date pdate;
   
   
   public BbsDTO() {
      // TODO Auto-generated constructor stub
   }

   public BbsDTO(int bnum, int bridx, String title, String content, String name, Date writedate,
         int readnum) {
      super();
      this.bnum = bnum;
      this.bridx = bridx;
      this.title = title;
      this.content = content;
      this.name = name;
      this.writedate = writedate;
      this.readnum = readnum;
   }
   
   public BbsDTO(int rnum, int bridx, String title, String name, Date writedate, String pstatus) {
      super();
      this.rnum = rnum;
      this.bridx = bridx;
      this.title = title;
      this.name = name;
      this.writedate = writedate;
      this.pstatus = pstatus;
      
   }
   
   public BbsDTO(String title, String dname, int eidx, String name, String grade, String item, String price, String content, Date writedate, String pstatus) {
      super();
      this.title = title;
      this.dname = dname;
      this.eidx = eidx;
      this.name = name;
      this.grade = grade;
      this.item = item;
      this.price = price;
      this.content = content;
      this.writedate = writedate;
      this.pstatus = pstatus;
   }
   
   public BbsDTO(String title, String dname, int eidx, String name, String grade, String content, Date writedate, String pstatus) {
      super();
      this.title = title;
      this.dname = dname;
      this.eidx = eidx;
      this.name = name;
      this.grade = grade;
      this.content = content;
      this.writedate = writedate;
      this.pstatus = pstatus;
   }
   
   public BbsDTO(String title, String dname, int eidx, String name, String grade, String type, Date stadate, Date enddate, String content, Date writedate, String pstatus) {
      super();
      this.title = title;
      this.dname = dname;
      this.eidx = eidx;
      this.name = name;
      this.grade = grade;
      this.type = type;
      this.stadate = stadate;
      this.enddate = enddate;
      this.content = content;
      this.writedate = writedate;
      this.pstatus = pstatus;
      
   }

   public BbsDTO(String dname, String name, String grade) {
	super();
	this.dname = dname;
	this.name = name;
	this.grade = grade;
   }
   
   public BbsDTO(String name, Date pdate) {
	super();
	this.name = name;
	this.pdate = pdate;
}

   public int getBnum() {
      return bnum;
   }

   public void setBnum(int bnum) {
      this.bnum = bnum;
   }

   public int getBridx() {
      return bridx;
   }

   public void setBridx(int bridx) {
      this.bridx = bridx;
   }

   public String getTitle() {
      return title;
   }

   public void setTitle(String title) {
      this.title = title;
   }

   public String getContent() {
      return content;
   }

   public void setContent(String content) {
      this.content = content;
   }

   public Date getWritedate() {
      return writedate;
   }

   public void setWritedate(Date writedate) {
      this.writedate = writedate;
   }

   public int getReadnum() {
      return readnum;
   }

   public void setReadnum(int readnum) {
      this.readnum = readnum;
   }

   public int getRnum() {
      return rnum;
   }

   public void setRnum(int rnum) {
      this.rnum = rnum;
   }

   public String getDname() {
      return dname;
   }

   public void setDname(String dname) {
      this.dname = dname;
   }

   public String getName() {
      return name;
   }

   public void setName(String name) {
      this.name = name;
   }

   public String getGrade() {
      return grade;
   }

   public void setGrade(String grade) {
      this.grade = grade;
   }

   public String getItem() {
      return item;
   }

   public void setItem(String item) {
      this.item = item;
   }

   public String getPrice() {
      return price;
   }

   public void setPrice(String price) {
      this.price = price;
   }

   public String getType() {
      return type;
   }

   public void setType(String type) {
      this.type = type;
   }

   public Date getStadate() {
      return stadate;
   }

   public void setStadate(Date stadate) {
      this.stadate = stadate;
   }

   public Date getEnddate() {
      return enddate;
   }

   public void setEnddate(Date enddate) {
      this.enddate = enddate;
   }

   public int getEidx() {
      return eidx;
   }

   public void setEidx(int eidx) {
      this.eidx = eidx;
   }

   public String getPstatus() {
	return pstatus;
   }

   public void setPstatus(String pstatus) {
	this.pstatus = pstatus;
   }

   public Date getPdate() {
	return pdate;
   }

   public void setPdate(Date pdate) {
	this.pdate = pdate;
   }   
   
   
   
}
