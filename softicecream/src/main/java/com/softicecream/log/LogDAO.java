package com.softicecream.log;


import java.util.*;
import java.sql.*;
import java.sql.Date;


public class LogDAO{
   
   private Connection conn;
   private ResultSet rs;
   private PreparedStatement ps;
   
   private int avrcount;
   
   private int count;
   private String act;
   private ArrayList<String[]> log;
   
   //경로저장용
   private String ename;
   private String avrop;
   private String id;
   
   public LogDAO() {
      act="방문";
      log=new ArrayList<String[]>();
   }
   
   public String getId() {
      return id;
   }

   public void setId(String id) {
      this.id = id;
   }

   public String getAvrop() {
      return avrop;
   }

   public void setAvrop(String avrop) {
      this.avrop = avrop;
   }

   public int getAvrcount() {
      return avrcount;
   }

   public void setAvrcount(int avrcount) {
      this.avrcount = avrcount;
   }

   public String getEname() {
      return ename;
   }

   public void setEname(String ename) {
      this.ename = ename;
   }

   public int getCount() {
      return count;
   }
   public void setCount(int count) {
      this.count = count;
   }
   public String getAct() {
      return act;
   }
   public void setAct(String act) {
      this.act = act;
   }
   public ArrayList getLog() {
      return log;
   }
   public void setLog(ArrayList log) {
      this.log = log;
   }

   public void addlog(String[] log_s) {
      log.add(log_s);
//      String[] test=log.get(count-1);
//            for(int i=0;i<log_s.length;i++){
//               System.out.println(test[i]);
//            }
//            System.out.println(count);
   }
   public int insertlog() {
      try {
         int count=0;
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         for(int i=0;i<log.size();i++) {
         String sql="insert into log values "
               + "(?,?,to_date(?,'YYYY-MM-DD HH24:MI:SS'),?) ";
         ps=conn.prepareStatement(sql);
            String[] log_s=log.get(i);
            ps.setString(1, log_s[0]);
            ps.setString(2, log_s[1]);
            ps.setString(3, log_s[2]);
            ps.setString(4, log_s[3]);
            count+=ps.executeUpdate();
         }   
            log=new ArrayList<String[]>();
            System.out.println("log초기화");
            return count;
      } catch (Exception e) {
         // TODO: handle exception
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
   //로그보기
   public ArrayList<LogDTO> logView(String id){
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select id,url,act, to_char(time, 'YYYY-MM-DD HH24:MI:SS') as times from log where id=? order by time desc";
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         rs=ps.executeQuery();
         ArrayList<LogDTO> arr=new ArrayList<LogDTO>();
         while(rs.next()) {
            String url=rs.getString("url");
            String time=rs.getString("times");
            String act=rs.getString("act");
            LogDTO dto=new LogDTO(id, url, time, act);
            arr.add(dto);
         }
         return arr;
      } catch (Exception e) {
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
   //로그 통계
   public ArrayList<LogDTO> logAvr(String avrop){
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select count("+avrop+") as count,"+avrop+" from "
               + "(select "+avrop+" from log) "
               + "group by "+avrop;
         ps=conn.prepareStatement(sql);
         rs=ps.executeQuery();
         ArrayList<LogDTO> arr=new ArrayList<LogDTO>();
         while(rs.next()) {
            int count=rs.getInt("count");
            avrcount+=count;
            String act=rs.getString(avrop);
            LogDTO dto=new LogDTO(count, act);
            arr.add(dto);
         }
         return arr;
      } catch (Exception e) {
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

}
