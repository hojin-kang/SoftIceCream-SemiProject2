package com.softicecream.meetingroom;


public class MeetingRoomDTO {
	private int mridx;
	private String mrname;
	private String mrstatus;
	private int capacity;
	private int bkidx;
	private int eidx;
	private String start_time;
	private String end_time;
	private String purpose;
	
	
	
	// 준범 main영역에 출력하기 위한 변수
	private String name; //사원이름
	private String dname; //부서이름
	
	

	public MeetingRoomDTO(String mrname, String purpose, String start_time, String end_time, String name,
			String dname, int a) {
		super();
		this.mrname = mrname;
		this.purpose = purpose;
		this.start_time = start_time;
		this.end_time = end_time;
		this.name = name;
		this.dname = dname;
	}

	public MeetingRoomDTO(String mrname, String mrstatus, String start_time, String end_time, String name,
			String dname) {
		super();
		this.mrname = mrname;
		this.mrstatus = mrstatus;
		this.start_time = start_time;
		this.end_time = end_time;
		this.name = name;
		this.dname = dname;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getDname() {
		return dname;
	}

	public void setDname(String dname) {
		this.dname = dname;
	}

	public MeetingRoomDTO() {
		// TODO Auto-generated constructor stub
	}

	public MeetingRoomDTO(int mridx, String mrname, String mrstatus, int capacity) {
		super();
		this.mridx = mridx;
		this.mrname = mrname;
		this.mrstatus = mrstatus;
		this.capacity = capacity;
	}
	
	public MeetingRoomDTO(int bkidx,int mridx,  int eidx, String start_time, String end_time, String purpose) {
		super();
		this.mridx = mridx;
		this.bkidx = bkidx;
		this.eidx = eidx;
		this.start_time = start_time;
		this.end_time = end_time;
		this.purpose = purpose;
	}
	
	public MeetingRoomDTO(int mridx, String mrname, String mrstatus, int capacity, int bkidx, int eidx, String start_time,
			String end_time, String purpose) {
		super();
		this.mridx = mridx;
		this.mrname = mrname;
		this.mrstatus = mrstatus;
		this.capacity = capacity;
		this.bkidx = bkidx;
		this.eidx = eidx;
		this.start_time = start_time;
		this.end_time = end_time;
		this.purpose = purpose;
	}

	public int getMridx() {
		return mridx;
	}

	public void setMridx(int mridx) {
		this.mridx = mridx;
	}

	public String getMrname() {
		return mrname;
	}

	public void setMrname(String mrname) {
		this.mrname = mrname;
	}

	public String getMrstatus() {
		return mrstatus;
	}

	public void setMrstatus(String mrstatus) {
		this.mrstatus = mrstatus;
	}

	public int getCapacity() {
		return capacity;
	}

	public void setCapacity(int capacity) {
		this.capacity = capacity;
	}

	public int getBkidx() {
		return bkidx;
	}

	public void setBkidx(int bkidx) {
		this.bkidx = bkidx;
	}

	public int getEidx() {
		return eidx;
	}

	public void setEidx(int eidx) {
		this.eidx = eidx;
	}

	public String getStart_time() {
		return start_time;
	}

	public void setStart_time(String start_time) {
		this.start_time = start_time;
	}

	public String getEnd_time() {
		return end_time;
	}

	public void setEnd_time(String end_time) {
		this.end_time = end_time;
	}

	public String getPurpose() {
		return purpose;
	}

	public void setPurpose(String purpose) {
		this.purpose = purpose;
	}
	
}
