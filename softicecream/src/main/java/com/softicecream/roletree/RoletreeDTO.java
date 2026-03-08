package com.softicecream.roletree;

public class RoletreeDTO {
	
	private int deptno;
	private String dname;
	private String name;
	private int grade;
	private String tel;
	private int eidx;
	private String email;
	private String myphoto;
	private String myself;
	
	public RoletreeDTO() {
		// TODO Auto-generated constructor stub
	}
	

	public RoletreeDTO(int deptno, String dname) {
		super();
		this.deptno = deptno;
		this.dname = dname;
	}


	public RoletreeDTO(String name, int grade) {
		super();
		this.name = name;
		this.grade = grade;
	}
	
	public RoletreeDTO(int eidx, String name, String dname, int grade, String tel, String email, String myphoto, String myself) {
		super();
		this.eidx = eidx;
		this.name = name;
		this.dname = dname;
		this.grade = grade;
		this.tel = tel;
		this.email = email;
		this.myphoto = myphoto;
		this.myself = myself;
		
	}


	public int getDeptno() {
		return deptno;
	}

	public void setDeptno(int deptno) {
		this.deptno = deptno;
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


	public int getGrade() {
		return grade;
	}


	public void setGrade(int grade) {
		this.grade = grade;
	}


	public String getTel() {
		return tel;
	}


	public void setTel(String tel) {
		this.tel = tel;
	}


	public int getEidx() {
		return eidx;
	}


	public void setEidx(int eidx) {
		this.eidx = eidx;
	}


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public String getMyphoto() {
		return myphoto;
	}


	public void setMyphoto(String myphoto) {
		this.myphoto = myphoto;
	}


	public String getMyself() {
		return myself;
	}


	public void setMyself(String myself) {
		this.myself = myself;
	}
	
	
	
}
