package com.softicecream.mail;

import java.sql.Date;

public class MailDTO {
	/* 메일 테이블 컬럼들 */
	private int mailidx; // 메일 번호
	private int receiverno; // 수신자 번호(받는사람)
	private String mtitle; // 메일 제목
	private String mcontent; // 메일 내용
	private int senderno; // 발송자 번호(보내는사람)
	private Date mwritedate; // 메일 발신 날짜
	private String mfname; // 메일 파일명
	private String mstatus;
	private String receiver_delete;
	private String sender_delete;
	
	/* 여기부터 컬럼 x */
	private String name; // 조인된 결과 사원 이름
	private String senderemail; // 보낸 사람 이메일 
	private String receivername; // 받는 사람 이름
	private String receiveremail; // 받는 사람 이메일
	

	
	

	public MailDTO(int mailidx, int receiverno, String mtitle, String mcontent, int senderno, Date mwritedate,
			String mfname, String mstatus, String receiver_delete, String sender_delete, String name) {
		super();
		this.mailidx = mailidx;
		this.receiverno = receiverno;
		this.mtitle = mtitle;
		this.mcontent = mcontent;
		this.senderno = senderno;
		this.mwritedate = mwritedate;
		this.mfname = mfname;
		this.mstatus = mstatus;
		this.receiver_delete = receiver_delete;
		this.sender_delete = sender_delete;
		this.name = name;
	}


	public MailDTO(int mailidx, int receiverno, String mtitle, String mcontent, int senderno, Date mwritedate,
			String mfname, String mstatus, String receiver_delete, String sender_delete, String name,
			String senderemail, String receivername, String receiveremail) {
		super();
		this.mailidx = mailidx;
		this.receiverno = receiverno;
		this.mtitle = mtitle;
		this.mcontent = mcontent;
		this.senderno = senderno;
		this.mwritedate = mwritedate;
		this.mfname = mfname;
		this.mstatus = mstatus;
		this.receiver_delete = receiver_delete;
		this.sender_delete = sender_delete;
		this.name = name;
		this.senderemail = senderemail;
		this.receivername = receivername;
		this.receiveremail = receiveremail;
	}


	public String getReceiver_delete() {
		return receiver_delete;
	}


	public void setReceiver_delete(String receiver_delete) {
		this.receiver_delete = receiver_delete;
	}


	public String getSender_delete() {
		return sender_delete;
	}


	public void setSender_delete(String sender_delete) {
		this.sender_delete = sender_delete;
	}
	
	
	public String getMstatus() {
		return mstatus;
	}


	public void setMstatus(String mstatus) {
		this.mstatus = mstatus;
	}

	public String getSenderemail() {
		return senderemail;
	}



	public void setSenderemail(String senderemail) {
		this.senderemail = senderemail;
	}



	public String getReceivername() {
		return receivername;
	}



	public void setReceivername(String receivername) {
		this.receivername = receivername;
	}



	public String getReceiveremail() {
		return receiveremail;
	}



	public void setReceiveremail(String receiveremail) {
		this.receiveremail = receiveremail;
	}



	public MailDTO() {
		// TODO Auto-generated constructor stub
	}


	public String getName() {
		return name;
	}



	public void setName(String name) {
		this.name = name;
	}



	public int getMailidx() {
		return mailidx;
	}

	public void setMailidx(int mailidx) {
		this.mailidx = mailidx;
	}

	public int getReceiverno() {
		return receiverno;
	}

	public void setReceiverno(int receiverno) {
		this.receiverno = receiverno;
	}

	public String getMtitle() {
		return mtitle;
	}

	public void setMtitle(String mtitle) {
		this.mtitle = mtitle;
	}

	public String getMcontent() {
		return mcontent;
	}

	public void setMcontent(String mcontent) {
		this.mcontent = mcontent;
	}

	public int getSenderno() {
		return senderno;
	}

	public void setSenderno(int senderno) {
		this.senderno = senderno;
	}

	public Date getMwritedate() {
		return mwritedate;
	}

	public void setMwritedate(Date mwritedate) {
		this.mwritedate = mwritedate;
	}

	public String getMfname() {
		return mfname;
	}

	public void setMfname(String mfname) {
		this.mfname = mfname;
	}
	

}
