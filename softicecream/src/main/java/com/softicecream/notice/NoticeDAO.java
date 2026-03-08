package com.softicecream.notice;

import java.sql.*;
import java.sql.Date;
import java.util.*;

public class NoticeDAO {
   Connection conn;
   PreparedStatement ps;
   ResultSet rs;
   
   public NoticeDAO() {
      // TODO Auto-generated constructor stub
   }
   public int noticeAdd(NoticeDTO dto) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="insert into board_reply "
               + "values(?,board_reply_bridx.nextval,?,?,?,sysdate,0,?)";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, dto.getBnum());
      ps.setString(2, dto.getTitle());
      ps.setString(3, dto.getContent());
      ps.setString(4, dto.getWriter());
      ps.setString(5, dto.getFname());
         int count=ps.executeUpdate();
         return count;
      }catch (Exception e) {
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch (Exception e2) {
            // TODO: handle exception
         }
      }
      
   }
   public int noticetotal(int bnum,String option,String key) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         if(option.equals("제목")) {
            option="title";
         }else {
            option="writer";
         }
         
         key="%" + key + "%";
         if(key.equals("")) {
            String sql="select count(*) from board_reply where bnum=?";
            ps=conn.prepareStatement(sql);
             ps.setInt(1, 2);
         }else {
            String sql="select count(*) from board_reply where bnum=? and "+option+" like ? order by bridx desc"; 
            ps=conn.prepareStatement(sql);
             ps.setInt(1, bnum);
             ps.setString(2, key);
         }  
         
         rs=ps.executeQuery();
         rs.next();
         int count=rs.getInt(1);
         return count==0?1:count;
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
   public int noticeUpdate(NoticeDTO dto,int bridx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="update board_reply set title=?,content=?,writedate=sysdate,fname=? where bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setString(1, dto.getTitle());
         ps.setString(2, dto.getContent());
         ps.setString(3, dto.getFname());
         ps.setInt(4, bridx);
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
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }
   public int noticeGetReadnum(int bridx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select readnum from board_reply where bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bridx);
         rs=ps.executeQuery();
         rs.next();
         int count=rs.getInt(1);
         return count;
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
   public void noticeReadnumUpdate(int bridx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         //int getnum=noticeGetReadnum(bridx);
         String sql="update board_reply set readnum=readnum+1 where bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bridx);
         ps.executeUpdate();
      }catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }
   public ArrayList<NoticeDTO> noticeList(int cp,int ls, int bnum){
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         int start=(cp-1)*ls+1;
         int end=cp*ls;
         String sql="select * from (select rownum as rnum,a.* from (select * from board_reply where bnum=? order by bridx desc) a) b where rnum>=? and rnum<=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bnum);
         ps.setInt(2,start);
         ps.setInt(3,end);
         rs=ps.executeQuery();
         
         ArrayList<NoticeDTO> arr=new ArrayList<NoticeDTO>();
         while(rs.next()) {
            int bridx=rs.getInt("bridx");
            String title=rs.getString("title");
            String content=rs.getString("content");
            String writer=rs.getString("writer");
            java.sql.Date writedate=rs.getDate("writedate");
            int readnum=rs.getInt("readnum");
            
            NoticeDTO dto=new NoticeDTO(bnum, bridx, title, content, writer, writedate, readnum);            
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
            // TODO: handle exception
         }
      }
   }
      public NoticeDTO noticeContent(int bridx) {
         try {
            conn=com.softicecream.db.SoftIceCreamDB.getCon();
            String sql="select * from board_reply where bridx=?";
            ps=conn.prepareStatement(sql);
            ps.setInt(1, bridx);
            rs=ps.executeQuery();
            NoticeDTO dto=null;
            if(rs.next()) {
               int bnum=rs.getInt("bnum");
               String title=rs.getString("title");
               String content=rs.getString("content");
               String writer=rs.getString("writer");
               java.sql.Date writedate=rs.getDate("writedate");
               int readnum=rs.getInt("readnum");
               String fname=rs.getString("fname");
               dto=new NoticeDTO(bnum, bridx, title, content, writer, writedate, readnum,fname);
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
            } catch (Exception e) {
               // TODO: handle exception
            }
         }
      }
      public int noticeDelete(int bridx) {
         try {
            conn=com.softicecream.db.SoftIceCreamDB.getCon();
            String sql="delete from board_reply where bridx=?";
            ps=conn.prepareStatement(sql);
            ps.setInt(1, bridx);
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
            } catch (Exception e2) {
               // TODO: handle exception
            }
         }
      }
      
      /* main영역 공지사항 상단 3개 가져오는 메서드 -준범 */
      public ArrayList<NoticeDTO> noticeTopThree() {
         try {
            conn = com.softicecream.db.SoftIceCreamDB.getCon();
            String sql="SELECT rownum,a.* "
                  + "FROM (SELECT * FROM board_reply WHERE bnum=2 order by bridx desc) a "
                  + "WHERE rownum>=1 and rownum<=3";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            ArrayList<NoticeDTO> arr = new ArrayList<>();
            NoticeDTO dto = null;
            while(rs.next()) {
               int bridx = rs.getInt("bridx");
               String title = rs.getString("title");
               Date writedate = rs.getDate("writedate");
               dto = new NoticeDTO();
               dto.setBridx(bridx);
               dto.setTitle(title);
               dto.setWritedate(writedate);
               arr.add(dto);
            }
            return arr;
         }catch(Exception e) {
            e.printStackTrace();
            return null;
         }finally {
            try {
               if(rs!=null) rs.close();
               if(ps!=null) ps.close();
               if(conn!=null) conn.close();
            }catch(Exception e2) {}
         }
      }
      
      /* main에서 공지 제목 클릭시 접속관련 메서드 -준범 */
      public int getBridx(String title) {
         try {
            conn = com.softicecream.db.SoftIceCreamDB.getCon();
            String sql = "SELECT bridx FROM board_reply WHERE title=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, title);
            rs = ps.executeQuery();
            int bridx = 0;
            if(rs.next()) {
               bridx = rs.getInt("bridx");
            }
            return bridx;
         }catch(Exception e) {
            e.printStackTrace();
            return -1;
         }finally {
            try {
               if(rs!=null) rs.close();
               if(ps!=null) ps.close();
               if(conn!=null) conn.close();
            }catch(Exception e2) {}
         }
      }
      public ArrayList<NoticeDTO> serch(int cp,int ls, int bnum,String key,String option){
          try {
             conn=com.softicecream.db.SoftIceCreamDB.getCon();
             if(option.equals("제목")) {
                option="title";
             }else {
                option="writer";
             }
             key="%" + key + "%";
             int start=(cp-1)*ls+1;
             int end=cp*ls;
             String sql="select * from (select rownum as rnum,a.* from (select * from board_reply where bnum=? and "+option+" like ? order by bridx desc) a) b where rnum>=? and rnum<=?";
             ps=conn.prepareStatement(sql);
             ps.setInt(1, bnum);
             ps.setString(2, key);
             ps.setInt(3,start);
             ps.setInt(4,end);
             rs=ps.executeQuery();
             
             ArrayList<NoticeDTO> arr=new ArrayList<NoticeDTO>();
             while(rs.next()) {
                int bridx=rs.getInt("bridx");
                String title=rs.getString("title");
                String content=rs.getString("content");
                String writer=rs.getString("writer");
                java.sql.Date writedate=rs.getDate("writedate");
                int readnum=rs.getInt("readnum");
                
                NoticeDTO dto=new NoticeDTO(bnum, bridx, title, content, writer, writedate, readnum);            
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
                // TODO: handle exception
             }
          }
       }
       
}
