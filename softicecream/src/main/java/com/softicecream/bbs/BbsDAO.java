package com.softicecream.bbs;

import java.sql.*;
import java.util.*;

public class BbsDAO {
   
   private Connection conn;
   private PreparedStatement ps;
   private ResultSet rs;
   
   public BbsDAO() {
      // TODO Auto-generated constructor stub
   }
   
   
   /**지출결의서 작성 메서드*/
   public int bbs_Exp_Write(String id, String title, String item, String price, String content) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="insert into expenses values (3,4,board_reply_bridx.nextval,(select eidx from emp where id=?),sysdate,?,?,?,?)";
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         ps.setString(2, title);
         ps.setString(3, item);
         ps.setString(4, price);
         ps.setString(5, content);
         int count=ps.executeUpdate();
         
         int rnum=3;
         payAdd(id,rnum);
         
         return count;
      }catch(Exception e) {
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**지출결의서 게시글 조회 메서드*/
   public BbsDTO bbs_Exp_Content(int bridx_s) {
      try {
         BbsDTO dto=null;
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="select title,dname,emp.eidx,name,grade,item,price,content,writedate,pstatus "
         		+ "from expenses, emp, dept, pay "
         		+ "where emp.eidx=expenses.eidx and dept.deptno=emp.deptno "
         		+ "and expenses.bridx=pay.pidx and bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bridx_s);
         rs=ps.executeQuery();
         while(rs.next()) {
            String title=rs.getString("title");
            String dname=rs.getString("dname");
            int eidx=rs.getInt("eidx");
            String name=rs.getString("name");
            String grade=rs.getString("grade");
            String item=rs.getString("item");
            String price=rs.getString("price");
            String content=rs.getString("content");
            java.sql.Date writedate=rs.getDate("writedate");
            String pstatus=rs.getString("pstatus");
            

            dto=new BbsDTO(title, dname, eidx, name, grade, item, price, content, writedate, pstatus);
         }
         
         return dto;
         
      }catch(Exception e) {
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**기안품의서 작성 메서드*/
   public int bbs_Dra_Write(String id, String title, String content) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="insert into draftProposal values (2,4,board_reply_bridx.nextval,(select eidx from emp where id=?),sysdate,?,?)";
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         ps.setString(2, title);
         ps.setString(3, content);
         int count=ps.executeUpdate();
         
         int rnum=2;
         payAdd(id,rnum);
         
         return count;
      }catch(Exception e) {
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**기안품의서 게시글 조회 메서드*/
   public BbsDTO bbs_Dra_Content(int bridx_s) {
      try {
         BbsDTO dto=null;
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="select title,dname,emp.eidx,name,grade,content,writedate,pstatus "
         		+ "from draftProposal, emp, dept,pay "
         		+ "where emp.eidx=draftProposal.eidx and dept.deptno=emp.deptno "
         		+ "and draftProposal.bridx=pay.pidx and bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bridx_s);
         rs=ps.executeQuery();
         while(rs.next()) {
            String title=rs.getString("title");
            String dname=rs.getString("dname");
            int eidx=rs.getInt("eidx");
            String name=rs.getString("name");
            String grade=rs.getString("grade");
            String content=rs.getString("content");
            java.sql.Date writedate=rs.getDate("writedate");
            String pstatus=rs.getString("pstatus");

            dto=new BbsDTO(title, dname, eidx, name, grade, content, writedate, pstatus);
         }
         return dto;
         
      }catch(Exception e) {
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**휴가신청서 작성 메서드*/
   public int bbs_Vac_Write(String id, String title, String type, String stadate, String enddate, String content) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="insert into vacation values (1,4,board_reply_bridx.nextval,(select eidx from emp where id=?),sysdate,?,?,?,?,?)";
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         ps.setString(2, title);
         ps.setString(3, type);
         ps.setString(4, stadate);
         ps.setString(5, enddate);
         ps.setString(6, content);
         int count=ps.executeUpdate();
         
         int rnum=1;
         payAdd(id,rnum);
         
         return count;
      }catch(Exception e) {
         e.printStackTrace();
         return -1;
      }finally {
         try {
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**휴가신청서 게시글 조회 메서드*/
   public BbsDTO bbs_Vac_Content(int bridx_s) {
      try {
         BbsDTO dto=null;
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="select title,dname,emp.eidx,name,grade,type,stadate,enddate,content,writedate,pstatus "
         		+ "from vacation, emp, dept,pay "
         		+ "where emp.eidx=vacation.eidx and dept.deptno=emp.deptno "
         		+ "and vacation.bridx=pay.pidx and bridx=?";
         ps=conn.prepareStatement(sql);
         ps.setInt(1, bridx_s);
         rs=ps.executeQuery();
         while(rs.next()) {
            String title=rs.getString("title");
            String dname=rs.getString("dname");
            int eidx=rs.getInt("eidx");
            String name=rs.getString("name");
            String grade=rs.getString("grade");
            String type=rs.getString("type");
            java.sql.Date stadate=rs.getDate("stadate");
            java.sql.Date enddate=rs.getDate("enddate");
            String content=rs.getString("content");
            java.sql.Date writedate=rs.getDate("writedate");
            String pstatus=rs.getString("pstatus");

            dto=new BbsDTO(title, dname, eidx, name, grade, type, stadate, enddate, content, writedate, pstatus);
         }
         return dto;
         
      }catch(Exception e) {
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**총 게시글 수 메서드*/
   public int getTotalCnt(String id) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="select count(*) from "
         		+ "(select * from "
         		+ "(select eidx,rnum,bridx,title,writedate, content "
         		+ "from expenses "
         		+ "UNION ALL "
         		+ "select eidx,rnum,bridx,title,writedate, content "
         		+ "from draftProposal "
         		+ "UNION ALL "
         		+ "select eidx,rnum,bridx,title,writedate, content "
         		+ "from vacation)"
         		+ "where eidx=(select eidx from emp where id=?))";
         
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         rs=ps.executeQuery();
         rs.next();
         int count=rs.getInt(1);
         return count==0?1:count;
      }catch(Exception e) {
         e.printStackTrace();
         return 1;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**총 게시글 수 메서드(결재승인 탭)_팀장*/
   public int getTotalCnt_Pay(String id) {
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         String sql="select count(*) from "
         		+ "(select eidx,rnum,bridx,title,writedate, content "
         		+ "from expenses "
         		+ "UNION ALL "
         		+ "select eidx,rnum,bridx,title,writedate, content "
         		+ "from draftProposal "
         		+ "UNION ALL "
         		+ "select eidx,rnum,bridx,title,writedate, content "
         		+ "from vacation)a join pay on a.bridx=pay.pidx "
         		+ "where rpnum=(select eidx from emp where id=?)";
         
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         rs=ps.executeQuery();
         rs.next();
         int count=rs.getInt(1);
         return count==0?1:count;
      }catch(Exception e) {
         e.printStackTrace();
         return 1;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   
   /**목록 관련 메서드*/
   public ArrayList<BbsDTO> bbsList(String id, int cp, int ls){
      try {
         conn=com.softicecream.db.SoftIceCreamDB.getCon();
         
         int start=(cp-1)*ls+1;
         int end=cp*ls;
         String sql="select * from "
         		+ "(select rownum as ronum,b.* from "
         		+ "(select a.rnum,a.bridx,emp.name,a.writedate,a.title,pay.pstatus from "
         		+ "(select rnum,bridx,eidx,writedate,title "
         		+ "from expenses "
         		+ "UNION ALL "
         		+ "select rnum,bridx,eidx,writedate,title "
         		+ "from draftProposal "
         		+ "UNION ALL "
         		+ "select rnum,bridx,eidx,writedate,title "
         		+ "from vacation)a join emp on a.eidx=emp.eidx join pay on a.bridx=pay.pidx "
         		+ "where emp.id=?"
         		+ "order by bridx desc)b)c where ronum>=? and ronum<=?";
         
         ps=conn.prepareStatement(sql);
         ps.setString(1, id);
         ps.setInt(2, start);
         ps.setInt(3, end);
         rs=ps.executeQuery();
         
         ArrayList<BbsDTO> arr=new ArrayList<BbsDTO>();
         while(rs.next()) {
            int rnum=rs.getInt("rnum");
            int bridx=rs.getInt("bridx");
            String title=rs.getString("title");
            String name=rs.getString("name");
            java.sql.Date writedate=rs.getDate("writedate");
            String pstatus=rs.getString("pstatus");
            
            BbsDTO dto=new BbsDTO(rnum, bridx, title, name, writedate, pstatus);
            arr.add(dto);
            
         }
         return arr;
      }catch(Exception e) {
         e.printStackTrace();
         return null;
      }finally {
         try {
            if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
         }catch(Exception e2) {}
      }
   }
   /**결재 폼 인사정보 불러오기 메서드*/
   public BbsDTO formContent(String username) {
	   try {
		   BbsDTO dto=null;
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="select dname,name,grade "
		   		+ "from emp,dept "
		   		+ "where emp.deptno=dept.deptno and name=?";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setString(1, username);
		   rs=ps.executeQuery();
		   
		   while(rs.next()) {
			   String dname=rs.getString("dname");
			   String name=rs.getString("name");
			   String grade=rs.getString("grade");
			   
			   dto=new BbsDTO(dname, name, grade);
		   }
		   return dto;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return null;
	   }finally {
		try {
			if(rs!=null)rs.close();
            if(ps!=null)ps.close();
            if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
   }
   
   /**결재 상태 등록 메서드*/
   public int payAdd(String id, int rnum) {
	   try {
		   
		   String sql="insert into pay values("
		   		+ "(select max(bridx) "
		   		+ "from (select eidx,rnum,bridx,title,writedate, content "
		   		+ "from expenses "
		   		+ "UNION ALL "
		   		+ "select eidx,rnum,bridx,title,writedate, content "
		   		+ "from draftProposal "
		   		+ "UNION ALL "
		   		+ "select eidx,rnum,bridx,title,writedate, content "
		   		+ "from vacation) "
		   		+ "where eidx=(select eidx from emp where id=?)),"
		   		+ "(select eidx from emp where id=?),"
		   		+ "(select eidx from emp "
		   		+ "where deptno=(select deptno from emp where id=?) and role=2),"
		   		+ "null,'대기',?)";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setString(1, id);
		   ps.setString(2, id);
		   ps.setString(3, id);
		   ps.setInt(4, rnum);
		   int count=ps.executeUpdate();
		   
		   return count;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(ps!=null)ps.close();
		}catch(Exception e2) {}
	}
   }
   
   /**결재 상태 업데이트 메서드(승인)*/
   public int payUpdate(int bridx_s) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="update pay set pdate=sysdate,pstatus='승인' where pidx=?";
		   ps=conn.prepareStatement(sql);
		   ps.setInt(1, bridx_s);
		   int count=ps.executeUpdate();

		   return count;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
   }
   
   /**결재 승인 완료 시 결재자 및 pdate 불러오기 메서드 */
   public BbsDTO apprLoad(int bridx_s) {
	   try {
		   BbsDTO dto=null;
		   
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="select name,pdate "
		   		+ "from pay,emp "
		   		+ "where pidx=? and pstatus='승인' and pay.rpnum=emp.eidx";
		   ps=conn.prepareStatement(sql);
		   ps.setInt(1, bridx_s);
		   rs=ps.executeQuery();
		   
		   while(rs.next()) {
		   String name=rs.getString("name");
		   java.sql.Date pdate=rs.getDate("pdate");
		   
		   dto=new BbsDTO(name, pdate);
		   }
		   
		   return dto;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return null;
	   }finally {
		try {
			if(rs!=null)rs.close();
			if(ps!=null)ps.close();	
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
   }
   
   /**role 구분에 따른 aside 결재승인 탭 open 메서드*/
   public boolean userRoleLoad (String id) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="select role from emp where id=?";
		   ps=conn.prepareStatement(sql);
		   ps.setString(1, id);
		   rs=ps.executeQuery();
		   rs.next();
		   int role=rs.getInt(1);
		   return role==2;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return false;
	   }finally {
		try {
			if(rs!=null)rs.close();
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
   }
   
   /**결재승인 탭 목록 불러오기 메서드*/
   public ArrayList<BbsDTO> payList(String id,int cp,int ls){
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   int start=(cp-1)*ls+1;
		   int end=cp*ls;
		   String sql="select * from "
		   		+ "(select rownum as ronum,b.* from "
		   		+ "(select bridx,a.rnum,title,name,writedate,pstatus from "
		   		+ "(select eidx,rnum,bridx,title,writedate, content "
		   		+ "from expenses "
		   		+ "UNION ALL "
		   		+ "select eidx,rnum,bridx,title,writedate, content "
		   		+ "from draftProposal "
		   		+ "UNION ALL "
		   		+ "select eidx,rnum,bridx,title,writedate, content "
		   		+ "from vacation)a join pay on a.bridx=pay.pidx join emp on pay.rqnum=emp.eidx "
		   		+ "where rpnum=(select eidx from emp where id=?) "
		   		+ "order by bridx desc)b)c where ronum>=? and ronum<=?";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setString(1, id);
		   ps.setInt(2, start);
		   ps.setInt(3, end);
		   rs=ps.executeQuery();
		   
		   ArrayList<BbsDTO> arr=new ArrayList<BbsDTO>();
		   
		   while(rs.next()) {
			   int rnum=rs.getInt("rnum");
			   int bridx=rs.getInt("bridx");
			   String title=rs.getString("title");
			   String name=rs.getString("name");
			   java.sql.Date writedate=rs.getDate("writedate");
			   String pstatus=rs.getString("pstatus");
			   
			   BbsDTO dto=new BbsDTO(rnum, bridx, title, name, writedate, pstatus);
			   arr.add(dto);
		   }
		   return arr;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return null;
	   }finally {
		try {
			if(rs!=null)rs.close();
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
   }
   
   /**결재승인 탭 대기건수 불러오기 메서드_팀장*/
   public int payApprCount(String id) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="select count(*) from pay where rpnum=(select eidx from emp where id=?) and pstatus='대기'";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setString(1, id);
		   rs=ps.executeQuery();
		   
		   rs.next();
		   int apprcount=rs.getInt(1);
		   return apprcount;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(rs!=null)rs.close();
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
	   
   }
   
   /**결재상신 탭 대기건수 불러오기 메서드_팀원*/
   public int payRequestCount(String id) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="select count(*) from pay where rqnum=(select eidx from emp where id=?) and pstatus='대기'";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setString(1, id);
		   rs=ps.executeQuery();
		   
		   rs.next();
		   int requestcount=rs.getInt(1);
		   return requestcount;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(rs!=null)rs.close();
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
	   
   }
   
   /**결재 상신 취소 메서드(삭제) 기안품의서 draftProposalForm*/
   public int bbs_Dra_Delete(int bridx) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="delete from draftProposal where bridx=?";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setInt(1, bridx);
		   int count=ps.executeUpdate();
		   
		   payDelete(bridx);
		   
		   return count;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
	   
   }
   
   /**결재 상신 취소 메서드(삭제) 지출결의서 expensesForm*/
   public int bbs_Exp_Delete(int bridx) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="delete from expenses where bridx=?";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setInt(1, bridx);
		   int count=ps.executeUpdate();
		   
		   payDelete(bridx);
		   
		   return count;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
	   
   }
   
   /**결재 상신 취소 메서드(삭제) 휴가신청서 vacationForm*/
   public int bbs_Vac_Delete(int bridx) {
	   try {
		   conn=com.softicecream.db.SoftIceCreamDB.getCon();
		   
		   String sql="delete from vacation where bridx=?";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setInt(1, bridx);
		   int count=ps.executeUpdate();
		   
		   payDelete(bridx);
		   
		   return count;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(ps!=null)ps.close();
			if(conn!=null)conn.close();
		}catch(Exception e2) {}
	}
	   
   }
   
   /**결재 상신 취소 메서드(삭제) pay table*/
   public int payDelete(int bridx) {
	   try {
		   String sql="delete from pay where pidx=?";
		   
		   ps=conn.prepareStatement(sql);
		   ps.setInt(1, bridx);
		   int count=ps.executeUpdate();
		   
		   return count;
	   }catch(Exception e) {
		   e.printStackTrace();
		   return -1;
	   }finally {
		try {
			if(ps!=null)ps.close();
		}catch(Exception e2) {}
	}

   }
}
