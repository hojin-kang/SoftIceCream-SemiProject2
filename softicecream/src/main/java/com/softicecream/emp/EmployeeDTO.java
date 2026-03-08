package com.softicecream.emp;

public class EmployeeDTO {

	private int eidx;
	private String id;
	private String pw;
	private String name;
	private String grade;
	private String tel;
	private String addr;
	private String role; // 역할
	private int deptno;
	private String email;
	private String dname;
	private String myself;
	private String estatus; // 주호 추가

	public EmployeeDTO() {
		// TODO Auto-generated constructor stub
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public EmployeeDTO(int eidx, String id, String pw, String name, String grade, String tel, String addr, String role,
			int deptno, String email) {
		super();
		this.eidx = eidx;
		this.id = id;
		this.pw = pw;
		this.name = name;
		this.grade = grade;
		this.tel = tel;
		this.addr = addr;
		this.role = role;
		this.deptno = deptno;
		this.email = email;
	}

	public EmployeeDTO(int eidx, String id, String pw, String name, String grade, String tel, String addr, String role,
			int deptno) {
		super();
		this.eidx = eidx;
		this.id = id;
		this.pw = pw;
		this.name = name;
		this.grade = grade;
		this.tel = tel;
		this.addr = addr;
		this.role = role;
		this.deptno = deptno;
	}

	public EmployeeDTO(int eidx, String id, String email, String grade, String tel, String addr, String role,
			String dname, String myself) {
		super();
		this.eidx = eidx;
		this.id = id;
		this.email = email;
		this.grade = grade;
		this.tel = tel;
		this.addr = addr;
		this.role = role;
		this.dname = dname;
		this.myself = myself;
	}
	
	public EmployeeDTO(int eidx, String id, String pw, String name, String email, String grade, String tel, String addr,
			int deptno, String role, String myself) {
		super();
		this.eidx = eidx;
		this.id = id;
		this.pw = pw;
		this.name = name;
		this.email = email;
		this.grade = grade;
		this.tel = tel;
		this.addr = addr;
		this.role = role;
		this.deptno = deptno;
		this.myself = myself;
	}

	public String getDname() {
		return dname;
	}

	public String getEstatus() {
		return estatus;
	}

	public void setEstatus(String estatus) {
		this.estatus = estatus;
	}

	public void setDname(String dname) {
		this.dname = dname;
	}

	public String getMyself() {
		return myself;
	}

	public void setMyself(String myself) {
		this.myself = myself;
	}

	public int getEidx() {
		return eidx;
	}

	public void setEidx(int eidx) {
		this.eidx = eidx;
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getPw() {
		return pw;
	}

	public void setPw(String pw) {
		this.pw = pw;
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

	public String getTel() {
		return tel;
	}

	public void setTel(String tel) {
		this.tel = tel;
	}

	public String getAddr() {
		return addr;
	}

	public void setAddr(String addr) {
		this.addr = addr;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public int getDeptno() {
		return deptno;
	}

	public void setDeptno(int deptno) {
		this.deptno = deptno;
	}

}
