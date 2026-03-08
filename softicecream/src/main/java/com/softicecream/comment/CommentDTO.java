package com.softicecream.comment;
import java.sql.*;
public class CommentDTO {
   private int commidx;
   private int bridx;
   private String content;
   private String writer;
   private Date writedate;
   private int ref;
   private int lev;
   private int step;
   
   public CommentDTO() {
      // TODO Auto-generated constructor stub
   }

   public CommentDTO(int commidx,int bridx, String content, String writer, Date writedate, int ref, int lev, int step) {
      super();
      this.commidx=commidx;
      this.bridx = bridx;
      this.content = content;
      this.writer = writer;
      this.writedate = writedate;
      this.ref = ref;
      this.lev = lev;
      this.step = step;
   }
   
   public int getCommidx() {
      return commidx;
   }

   public void setCommidx(int commidx) {
      this.commidx = commidx;
   }

   public int getBridx() {
      return bridx;
   }

   public void setBridx(int bridx) {
      this.bridx = bridx;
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

   public Date getWritedate() {
      return writedate;
   }

   public void setWritedate(Date writedate) {
      this.writedate = writedate;
   }

   public int getRef() {
      return ref;
   }

   public void setRef(int ref) {
      this.ref = ref;
   }

   public int getLev() {
      return lev;
   }

   public void setLev(int lev) {
      this.lev = lev;
   }

   public int getStep() {
      return step;
   }

   public void setStep(int step) {
      this.step = step;
   }
   
}


