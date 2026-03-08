package com.softicecream.calendar;

import java.sql.*;
import java.sql.Date;
import java.util.*;

public class calendarDAO {
   
   private Connection conn;
   private PreparedStatement ps;
   private ResultSet rs;
   private String cp;
   private int year;
   private int month;
   private int date;
   
   public calendarDAO() {
      
   }
   
   
   public int getYear() {
      return year;
   }


   public void setYear(int year) {
      this.year = year;
   }


   public int getMonth() {
      return month;
   }


   public void setMonth(int month) {
      this.month = month;
   }


   public int getDate() {
      return date;
   }


   public void setDate(int date) {
      this.date = date;
   }


   public String getCp() {
      return cp;
   }

   public void setCp(String cp) {
      this.cp = cp;
   }

   public int getDay(int year,int month){   //해당 달이 총 몇일인지 구하기
      
      int day=0;
      
      if(year%4==0&&year%100!=0||year%400==0){         
         if(month<=7&&month%2==0){
            day=30;
         }else if(month>=7&&month%2==0){
            day=31;
         }if(month<=7&&month%2!=0){
            day=31;
         }else if(month>=7&&month%2!=0){
            day=30;
         }

         if(month==2){
            day=29;
         }
   }else{
      
      if(month<=7&&month%2==0){
         day=30;
      }else if(month>=7&&month%2==0){
         day=31;
      }if(month<=7&&month%2!=0){
         day=31;
      }else if(month>=7&&month%2!=0){
         day=30;
      }

      if(month==2){
         day=28;
      }
      
         
   }
      return day;
   }
   
   public int getAllDay(int year) {   //1년의 총 일수 구하기
      
      int allday=0;
      
      if(year%4==0&&year%100!=0||year%400==0){
         allday=366;
      }else {
         allday=365;
      }
         
      return allday;
   }
   
   public int start(int year) {//2020년을 기준으로 년도별 1월1일 계산 계산 
      
      int start=4;
      int gijun=2020;
      int count=year-gijun;
      int rstart=start;
      for(int i=gijun;i<=year;i++) {
         if(i%4==0&&i%100!=0||i%400==0) {
            count++;
         }
         
      }//총 증가값 합산까지 계산완료
      for(int i=start;i<count+start;i++) {
         rstart++;
         if(rstart==8) {
            rstart=1;
            
         }
      }
      if(year%4==0&&year%100!=0||year%400==0) {
         rstart-=1;
      }
      return rstart;
   }
   public int monStart(int year,int month){//해당 달이 몇일부터 시작하는지 계산
      int rstart=start(year);
      int daycount=1;
      int realstart=month;
      int monthstart=rstart;//달의 시작요일
      
      for(int i=1;i<realstart;i++) {//1월 1일부터 몇일 후인지 구하기
         daycount+=getDay(year, i);
      }
      //System.out.println(daycount);//완료
      
      for(int i=rstart;i<daycount+rstart;i++){//해당 달 시작요일 구하기
         if(month!=1) {
         monthstart++;
         if(monthstart==8)monthstart=1;
         }
      }
      
         if(month!=1) {
         monthstart-=1;
         }
      
      if(year==2028&&month==1)monthstart=7;
      return monthstart;
   }
   
   
   public int calendarAdd(calendarDTO dto,String id) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="insert into calendar "
               + "values(calendar_cidx.nextval,(select eidx from emp where id=?),?,?,?)";
         ps=conn.prepareStatement(sql);
         ps.setString(1,id);
         ps.setDate(2, dto.getCdate());
         ps.setString(3, dto.getCtitle());
         ps.setString(4, dto.getBcontent());
         int count=ps.executeUpdate();
         return count;
      }catch (Exception e) {
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
            
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
      
      
   }
   public int calendarCount(java.sql.Date cdate,String id) {
      try {
         int rt=0;
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select count(*) from calendar where cdate=? and eidx=(select eidx from emp where id=?)";
         ps=conn.prepareStatement(sql);
         ps.setDate(1, cdate);
         ps.setString(2, id);
         rs=ps.executeQuery();
         if(rs.next()) {
         rt=rs.getInt(1);
         
         }
         return rt;
      }catch (Exception e) {
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();   
         }catch (Exception e) {
            // TODO: handle exception
         }
      }
   }
   public ArrayList<calendarDTO> calendarList(java.sql.Date cdate,String id){
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select * from "
               + "(select rownum as rnum,a.* from "
               + "(select * from calendar where cdate=? and eidx=(select eidx from emp where id=?) order by cidx desc)a)b "
               + "where rnum>=1 and rnum<=3";
         ps=conn.prepareStatement(sql);
         ps.setDate(1, cdate);
         ps.setString(2, id);
         rs=ps.executeQuery();
         
         ArrayList<calendarDTO> arr=new ArrayList<calendarDTO>();
         while(rs.next()) {
            int cidx=rs.getInt("cidx");
            int eidx=rs.getInt("eidx");
            String ctitle=rs.getString("ctitle");
            String bcontent=rs.getString("bcontent");
            calendarDTO dto=new calendarDTO(cidx, eidx, cdate, ctitle, bcontent);
            arr.add(dto);
         }
         return arr;
      }catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch (Exception e) {
            
         }
      }
   }
   public ArrayList<calendarDTO> calendarList(String id,java.sql.Date cdate){
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select * from calendar where cdate=? and eidx=(select eidx from emp where id=?) order by cidx desc";
         ps=conn.prepareStatement(sql);
         ps.setDate(1, cdate);
         ps.setString(2, id);
         rs=ps.executeQuery();
         
         ArrayList<calendarDTO> arr=new ArrayList<calendarDTO>();
         while(rs.next()) {
            int cidx=rs.getInt("cidx");
            int eidx=rs.getInt("eidx");
            String ctitle=rs.getString("ctitle");
            String bcontent=rs.getString("bcontent");
            calendarDTO dto=new calendarDTO(cidx, eidx, cdate, ctitle, bcontent);
            arr.add(dto);
         }
         return arr;
      }catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }
   public calendarDTO calendarContent(int cidx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select * from calendar where cidx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1,cidx);
         rs=ps.executeQuery();
         calendarDTO dto=null;
         if(rs.next()) {
            int eidx=rs.getInt("eidx");
            Date cdate=rs.getDate("cdate");
            String ctitle=rs.getString("ctitle");
            String bcontent=rs.getString("bcontent");
            dto=new calendarDTO(cidx,eidx, cdate, ctitle, bcontent);
         }
         return dto;
      }catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }
   public int calendarDelete(int cidx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="delete from calendar where cidx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, cidx);
         int count=ps.executeUpdate();
         return count;
      }catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch (Exception e) {
            // TODO: handle exception
         }
      }
   }
   
}
