package com.softicecream.log;
import java.sql.Date;
public class LogDTO {
   private String id;
   private String url;
   private Date time;
   private String act;
   private String time_s;
   
   private int count;
   public LogDTO() {
      // TODO Auto-generated constructor stub
   }
   
   public LogDTO(String id, String url, String time_s, String act) {
	super();
	this.id = id;
	this.url = url;
	this.time_s = time_s;
	this.act = act;
}

   public LogDTO(String id, String url, Date time, String act) {
      super();
      this.id = id;
      this.url = url;
      this.time = time;
      this.act = act;
   }

   public String getTime_s() {
	return time_s;
}

   public void setTime_s(String time_s) {
	this.time_s = time_s;
   }

   public LogDTO(int count, String act) {
	super();
	this.count = count;
	this.act = act;
}

   public int getCount() {
	return count;
}

   public void setCount(int count) {
	this.count = count;
   }

   public String getId() {
      return id;
   }

   public void setId(String id) {
      this.id = id;
   }

   public String getUrl() {
      return url;
   }

   public void setUrl(String url) {
      this.url = url;
   }

   public Date getTime() {
      return time;
   }

   public void setTime(Date time) {
      this.time = time;
   }

   public String getAct() {
      return act;
   }

   public void setAct(String act) {
      this.act = act;
   }
   
}
