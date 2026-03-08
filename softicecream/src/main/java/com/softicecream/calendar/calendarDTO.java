package com.softicecream.calendar;

import java.sql.*;
public class calendarDTO {
   
   private int cidx;
   private int eidx;
   private Date cdate;
   private String ctitle;
   private String bcontent;
   
   public calendarDTO() {
      // TODO Auto-generated constructor stub
   }
   
   public calendarDTO(String ctitle) {
      super();
      this.ctitle = ctitle;
   }

   public calendarDTO(int cidx, int eidx, Date cdate, String ctitle, String bcontent) {
      super();
      this.cidx = cidx;
      this.eidx = eidx;
      this.cdate = cdate;
      this.ctitle = ctitle;
      this.bcontent = bcontent;
   }

   public int getCidx() {
      return cidx;
   }

   public void setCidx(int cidx) {
      this.cidx = cidx;
   }

   public int getEidx() {
      return eidx;
   }

   public void setEidx(int eidx) {
      this.eidx = eidx;
   }

   public Date getCdate() {
      return cdate;
   }

   public void setCdate(Date cdate) {
      this.cdate = cdate;
   }

   public String getCtitle() {
      return ctitle;
   }

   public void setCtitle(String ctitle) {
      this.ctitle = ctitle;
   }

   public String getBcontent() {
      return bcontent;
   }

   public void setBcontent(String bcontent) {
      this.bcontent = bcontent;
   }
   
   
}
