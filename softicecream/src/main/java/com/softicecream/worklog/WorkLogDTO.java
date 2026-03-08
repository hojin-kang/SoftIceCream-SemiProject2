package com.softicecream.worklog;

import java.time.LocalDateTime;

public class WorkLogDTO {
	private int eidx;
	private String intime;
	private String outtime;
	private String intimedate;
	public WorkLogDTO() {

	}

	public WorkLogDTO(int eidx, String intimedate, String intime, String outtime) {
		super();
		this.eidx = eidx;
		this.intimedate = intimedate;
		this.intime = intime;
		this.outtime = outtime;
	}
	public WorkLogDTO(int eidx,String intime, String outtime) {
		super();
		this.eidx = eidx;
		this.intime = intime;
		this.outtime = outtime;
	}
	public int getEidx() {
		return eidx;
	}

	public void setEidx(int eidx) {
		this.eidx = eidx;
	}

	public String getIntime() {
		return intime;
	}

	public void setIntime(String intime) {
		this.intime = intime;
	}
	
	public String getIntimedate() {
		return intimedate;
	}

	public void setIntimedate(String intimedate) {
		this.intimedate = intimedate;
	}

	public String getOuttime() {
		return outtime;
	}

	public void setOuttime(String outtime) {
		this.outtime = outtime;
	}
	
}
