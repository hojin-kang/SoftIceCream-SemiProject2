package com.softicecream.chat;

import java.sql.*;
import java.util.*;

public class ChatDAO {
   private String link;
   private String click;
   private Connection conn;
   private PreparedStatement ps;
   private ResultSet rs;

   public ChatDAO() {
      // TODO Auto-generated constructor stub
   }

   public String getLink() {
      return link;
   }

   public void setLink(String link) {
      this.link = link;
   }

   public String getClick() {
      return click;
   }

   public void setClick(String click) {
      this.click = click;
   }

   /* 검색결과 */
   public ArrayList<ChatDTO> serch(String name) {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         name = "%" + name + "%";
         String sql = "select * from "
               + "(select e.*,dname "
               + "from emp e,dept d "
               + "where  e.deptno=d.deptno "
               + "order by eidx desc) "
               + "where name like ? or id like ?";
         ps = conn.prepareStatement(sql);
         ps.setString(1, name);
         ps.setString(2, name);
         rs = ps.executeQuery();
         ArrayList<ChatDTO> arr = new ArrayList<ChatDTO>();
         while (rs.next()) {
            int eidx = rs.getInt("eidx");
            String id = rs.getString("id");
            String dbname = rs.getString("name");
            String grade = rs.getString("grade");
            switch(grade){
            case "1":grade="부장";break;
            case "2":grade="차장";break;
            case "3":grade="과장";break;
            case "4":grade="대리";break;
            case "5":grade="주임";break;
            case "6":grade="신입";break;
            }
            String dname = rs.getString("dname");
            String myphoto="/softicecream/images/"+rs.getString("myphoto");
            System.out.println(myphoto);
            if(myphoto==null) {
               myphoto="/softicecream/logoImg/noimg.jpg";
            }
            ChatDTO dto = new ChatDTO(id, dbname, eidx, grade, dname,myphoto);
            arr.add(dto);
         }
         return arr;
      } catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      } finally {
         try {
            if (rs != null)
               rs.close();
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }

   /* 검색전 */
   public ArrayList<ChatDTO> serchAll() {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         String sql = "select e.*,dname "
               + "from emp e,dept d "
               + "where  e.deptno=d.deptno "
               + "order by eidx desc";
         ps = conn.prepareStatement(sql);
         rs = ps.executeQuery();
         ArrayList<ChatDTO> arr = new ArrayList<ChatDTO>();
         while (rs.next()) {
            int eidx = rs.getInt("eidx");
            String id = rs.getString("id");

            String dbname = rs.getString("name");
            String grade = rs.getString("grade");
           
            switch(grade){
            case "1":grade="부장";break;
            case "2":grade="차장";break;
            case "3":grade="과장";break;
            case "4":grade="대리";break;
            case "5":grade="주임";break;
            case "6":grade="신입";break;
            }
            
            String dname = rs.getString("dname");
            String myphoto="/softicecream/images/"+rs.getString("myphoto");
            if(myphoto==null) {
               myphoto="/softicecream/logoImg/noimg.jpg";
            }
            ChatDTO dto = new ChatDTO(id, dbname, eidx, grade, dname,myphoto);

            arr.add(dto);
         }
         return arr;
      } catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      } finally {
         try {
            if (rs != null)
               rs.close();
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }

   public int chatWrite(ChatDTO dto) {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         String sql = "insert into chat values(?,?,?,sysdate,'no')";
         ps = conn.prepareStatement(sql);
         ps.setString(1, dto.getCfrom());
         ps.setString(2, dto.getCto());
         ps.setString(3, dto.getContent());
         int count = ps.executeUpdate();
         return count;

      } catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return -1;
      } finally {
         try {
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e) {
            // TODO: handle exception
         }
      }

   }

   /* 대화내용 */
   public ArrayList<ChatDTO> chatLog(String cfrom, String cto) {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         String sql = "select myphoto,name,a.*,to_char(a.ctime, 'YYYY-MM-DD HH24:MI') as time " + "from emp," + "(select * "
               + "from chat " + "where cfrom=? and cto=? " + "or cfrom=? " + "and cto=? ) a " + "where id=a.cfrom "
               + "order by ctime asc";
         ps = conn.prepareStatement(sql);
         ps.setString(1, cfrom);
         ps.setString(2, cto);
         ps.setString(3, cto);
         ps.setString(4, cfrom);
         rs = ps.executeQuery();
         ArrayList<ChatDTO> arr = new ArrayList<ChatDTO>();
         while (rs.next()) {
            String ename = rs.getString("name");
            String dbcfrom = rs.getString("cfrom");
            String dbcto = rs.getString("cto");
            String content = rs.getString("content");
            String ctime = rs.getString("time");
            String cread = rs.getString("cread");
            String myphoto=rs.getString("myphoto");
            if(myphoto==null) {
               myphoto="/softicecream/logoImg/noimg.jpg";
            }
            ChatDTO dto = new ChatDTO(dbcfrom, dbcto, content, ctime, cread, ename,myphoto);

            arr.add(dto);
         }
         return arr;
      } catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      } finally {
         try {
            if (rs != null)
               rs.close();
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }

   /* 대화기록 */
   public ArrayList<ChatDTO> mainLog(String id) {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         String sql = "select a.chatlist,count(case when c.cread = 'no' and cfrom <> ? then 1 end) as no_count,e.name,e.myphoto "
               + "from "
               + "(select distinct chatlist from(select distinct cto as chatlist from chat where cfrom= ? "
               + "union " + "select distinct cfrom as chatlist from chat where cto= ?)) a "
               + "left join chat c on ((c.cfrom = a.chatlist and c.cto = ?) "
               + "or(c.cfrom = ? and c.cto = a.chatlist)),emp e " + "where e.id = a.chatlist "
               + "group by a.chatlist,e.name,e.myphoto " + "order by no_count desc";
         ps = conn.prepareStatement(sql);
         ps.setString(1, id);
         ps.setString(2, id);
         ps.setString(3, id);
         ps.setString(4, id);
         ps.setString(5, id);
         rs = ps.executeQuery();
         ArrayList<ChatDTO> arr = new ArrayList<ChatDTO>();
         while (rs.next()) {
            String cfrom = rs.getString(1);
            int noread = rs.getInt(2);
            String ename = rs.getString(3);
            String myphoto=rs.getString("myphoto");
            if(myphoto==null) {
               myphoto="/softicecream/logoImg/noimg.jpg";
            }
            ChatDTO dto = new ChatDTO(cfrom, noread, ename,myphoto);

            arr.add(dto);
         }
         return arr;
      } catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
         return null;
      } finally {
         try {
            if (rs != null)
               rs.close();
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }

   public void readYes(String cfrom, String cto) {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         String sql = "update chat set cread='yes' where cfrom=? and cto=?";
         ps = conn.prepareStatement(sql);
         ps.setString(1, cto);
         ps.setString(2, cfrom);
         ps.executeUpdate();
      } catch (Exception e) {
         // TODO: handle exception
         e.printStackTrace();
      } finally {
         try {
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e) {
            // TODO: handle exception
         }
      }

   }

   public int noReadCount(String id) {
      try {
         conn = com.softicecream.db.SoftIceCreamDB.getCon();
         String sql = "select count(case when cread='no' then 1 end) from chat where cto=?";
         ps = conn.prepareStatement(sql);
         ps.setString(1, id);
         rs = ps.executeQuery();
         rs.next();
         int count = rs.getInt(1);
         return count;
      } catch (Exception e) {
         e.printStackTrace();
         return 0;
      } finally {
         try {
            if (rs != null)
               rs.close();
            if (ps != null)
               ps.close();
            if (conn != null)
               conn.close();
         } catch (Exception e2) {
            // TODO: handle exception
         }
      }
   }

}
