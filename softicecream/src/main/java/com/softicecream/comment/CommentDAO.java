package com.softicecream.comment;

import java.sql.*;
import java.util.*;

public class CommentDAO {
   private Connection conn;
   private PreparedStatement ps;
   private ResultSet rs;
   private int bridx;
   private int cp;
   private String link;
   public CommentDAO() {
      // TODO Auto-generated constructor stub
   }
   
   public String getLink() {
	return link;
}

   public void setLink(String link) {
	this.link = link;
   }

   public int getCp() {
      return cp;
   }

   public void setCp(int cp) {
      this.cp = cp;
   }

   public int getBridx() {
      return bridx;
   }

   public void setBridx(int bridx) {
      this.bridx = bridx;
   }
   public int getMaxRef() {
      try {
      //게시글 등록에서 connection객체 사용하기때문에 생성 X
         String sql="select max(ref) from board_comment";
         ps=conn.prepareStatement(sql);
         rs=ps.executeQuery();
         int ref=0; //검색결과가 없어도 0이라는 숫자를 돌려주도록
         if(rs.next()) {
            ref=rs.getInt(1);
         }
         return ref;
      }catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return 0;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            //게시글 등록에서 메소드를 사용하기 때문에 Connection객체 반환X
         }catch (Exception e) {
         
         }
      }
   }
   public int commentAdd(CommentDTO dto) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         int ref=getMaxRef();
         String sql="insert into board_comment values(board_comment_commidx.nextval,?,?,?,sysdate,?,0,0)";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, dto.getBridx());
         ps.setString(2, dto.getContent());
         ps.setString(3, dto.getWriter());
         ps.setInt(4, ref+1);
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
   public int commentReAdd(CommentDTO dto) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         updateSun(dto.getRef(),dto.getStep()+1);
         String sql="insert into board_comment values(board_comment_commidx.nextval,?,?,?,sysdate,?,?,?)";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, dto.getBridx());
         ps.setString(2, dto.getContent());
         ps.setString(3, dto.getWriter());
         ps.setInt(4, dto.getRef());
         ps.setInt(5, dto.getLev()+1);
         ps.setInt(6, dto.getStep()+1);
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
   public void updateSun(int ref,int sun) {
      try {
         String sql="update board_comment "
               + "set step=step+1 "
               + "where ref=? and step>=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, ref);
         ps.setInt(2, sun);
         ps.executeUpdate();
      }catch (Exception e) {
         e.printStackTrace();         
      }finally {
         try {
            if(ps!=null)ps.close();
         }catch (Exception e) {
            // TODO: handle exception
         }
   }
}
   public ArrayList<CommentDTO> commentList(int cp,int ls,int bridx){
      try {
      conn=com.softicecream.db.SoftIceCreamDB.getCon();
      int start=(cp-1)*ls+1;
        int end=cp*ls;
      String sql="select * from (select rownum as rnum,a.* from (select * from board_comment where bridx=? order by ref desc,step asc) a) b where rnum>=? and rnum<=?";
               
        ps=conn.prepareStatement(sql);
        ps.setInt(1, bridx);
        ps.setInt(2,start);
        ps.setInt(3,end);
        rs=ps.executeQuery();
        
        ArrayList<CommentDTO> arr=new ArrayList<CommentDTO>();
        while(rs.next()) {
           int commidx=rs.getInt("commidx");
           String content=rs.getString("content");
           String writer=rs.getString("writer");
           java.sql.Date writedate=rs.getDate("writedate");
           int ref=rs.getInt("ref");
           int lev=rs.getInt("lev");
           int step=rs.getInt("step");
           CommentDTO dto=new CommentDTO(commidx,bridx, content, writer, writedate, ref, lev, step);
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
   public int commentCount(int bridx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="select count(*) from board_comment where bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bridx);
         rs=ps.executeQuery();
         rs.next();
         int commcount=rs.getInt(1);
         return commcount;
      } catch (Exception e) {
         e.printStackTrace();
         return -1;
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
   public int commentDelete(int commidx) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         String sql="delete from board_comment where commidx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, commidx);
         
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
   
}