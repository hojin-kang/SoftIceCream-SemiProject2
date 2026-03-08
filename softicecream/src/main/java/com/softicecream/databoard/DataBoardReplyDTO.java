package com.softicecream.databoard;

public class DataBoardReplyDTO {
	private int bnum;
	private int bridx;
	private String title;
	private String content;
	private String writer;
	private String writedate;
	private int readnum;
	private String fname;
	public DataBoardReplyDTO() {
		
	}

	

	public DataBoardReplyDTO(int bnum, int bridx, String title, String content, String writer, String writedate,
			int readnum, String fname) {
		super();
		this.bnum = bnum;
		this.bridx = bridx;
		this.title = title;
		this.content = content;
		this.writer = writer;
		this.writedate = writedate;
		this.readnum = readnum;
		this.fname = fname;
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

	public String getWriter() {
		return writer;
	}

	public void setWriter(String writer) {
		this.writer = writer;
	}

	public String getWritedate() {
		return writedate;
	}

	public void setWritedate(String writedate) {
		this.writedate = writedate;
	}

	public int getReadnum() {
		return readnum;
	}
	
	public void setReadnum(int readnum) {
		this.readnum = readnum;
	}

	public int getBnum() {
		return bnum;
	}

	public void setBnum(int bnum) {
		this.bnum = bnum;
	}

	public String getFname() {
		return fname;
	}

	public void setFname(String fname) {
		this.fname = fname;
	}
	
	
}
