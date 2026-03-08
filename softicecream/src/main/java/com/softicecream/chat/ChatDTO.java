package com.softicecream.chat;

import java.sql.*;

public class ChatDTO {
	private String cfrom;// 보내는사람
	private String cto;// 받는사람
	private String content;// 내용
	private Date ctime; // 보낸시간
	private String cread;// 읽음확인
	private String time;

	private String ename;// emp이름
	private int eidx;
	private String grade;
	private int deptno;
	private int noread;
	private String myphoto;

	private String dname;

	public ChatDTO() {
		// TODO Auto-generated constructor stub
	}
	// 안읽은 대화내용들

	// 대화내역용
	public ChatDTO(String cfrom) {
		super();
		this.cfrom = cfrom;
	}

	public ChatDTO(String cto, String ename, int eidx, String grade, String dname, String myphoto) {
		super();
		this.cto = cto;
		this.ename = ename;
		this.eidx = eidx;
		this.grade = grade;
		this.dname = dname;
		this.myphoto = myphoto;
	}

	public String getDname() {
		return dname;
	}

	public void setDname(String dname) {
		this.dname = dname;
	}

	public ChatDTO(String cfrom, String cto, String content, String time, String cread, String ename, String myphoto) {
		super();
		this.cfrom = cfrom;
		this.cto = cto;
		this.content = content;
		this.time = time;
		this.cread = cread;
		this.ename = ename;
		this.myphoto = myphoto;
	}

	public ChatDTO(String cfrom, int noread, String ename, String myphoto) {
		super();
		this.cfrom = cfrom;
		this.noread = noread;
		this.ename = ename;
		this.myphoto = myphoto;
	}

	public ChatDTO(String cfrom, String cto, String content, Date ctime, String cread) {
		super();
		this.cfrom = cfrom;
		this.cto = cto;
		this.content = content;
		this.ctime = ctime;
		this.cread = cread;
	}

	public ChatDTO(String cto, String ename) {
		super();
		this.cto = cto;
		this.ename = ename;
	}

	public ChatDTO(String cto, String ename, int eidx, String grade, int deptno, String myphoto) {
		super();
		this.cto = cto;
		this.ename = ename;
		this.eidx = eidx;
		this.grade = grade;
		this.deptno = deptno;
		this.myphoto = myphoto;
	}

	public String getMyphoto() {
		return myphoto;
	}

	public void setMypoto(String myphoto) {
		this.myphoto = myphoto;
	}

	public String getTime() {
		return time;
	}

	public void setTime(String time) {
		this.time = time;
	}

	public int getNoread() {
		return noread;
	}

	public void setNoread(int noread) {
		this.noread = noread;
	}

	public int getEidx() {
		return eidx;
	}

	public void setEidx(int eidx) {
		this.eidx = eidx;
	}

	public String getGrade() {
		return grade;
	}

	public void setGrade(String grade) {
		this.grade = grade;
	}

	public int getDeptno() {
		return deptno;
	}

	public void setDeptno(int deptno) {
		this.deptno = deptno;
	}

	public String getEname() {
		return ename;
	}

	public void setEname(String ename) {
		this.ename = ename;
	}

	public String getCfrom() {
		return cfrom;
	}

	public void setCfrom(String cfrom) {
		this.cfrom = cfrom;
	}

	public String getCto() {
		return cto;
	}

	public void setCto(String cto) {
		this.cto = cto;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public Date getCtime() {
		return ctime;
	}

	public void setCtime(Date ctime) {
		this.ctime = ctime;
	}

	public String getCread() {
		return cread;
	}

	public void setCread(String cread) {
		this.cread = cread;
	}

}
