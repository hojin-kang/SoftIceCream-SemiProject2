package com.softicecream.roletree;

import java.sql.*;
import java.util.ArrayList;

public class RoletreeDAO {
	
	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	public RoletreeDAO() {
		// TODO Auto-generated constructor stub
	}
	/**조직도 부서명 불러오기 메서드*/
	public ArrayList<RoletreeDTO> RoletreeList() {
		try {
			
			conn=com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="select * from dept";
			ps=conn.prepareStatement(sql);
			rs=ps.executeQuery();
			
			ArrayList<RoletreeDTO> arr=new ArrayList<RoletreeDTO>();
			
			while(rs.next()) {
				int deptno=rs.getInt("deptno");
				String dname=rs.getString("dname");
				
				RoletreeDTO dto=new RoletreeDTO(deptno, dname);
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
	   /**각부서별 사원(직급) 불러오기 메서드*/
	   public ArrayList<RoletreeDTO> empList(String dname){
	      try {
	         conn=com.softicecream.db.SoftIceCreamDB.getCon();
	         
	         String sql="select name, grade, eidx from emp "
	               + "where deptno=(select deptno from dept where dname=?) order by grade asc";
	         
	         ps=conn.prepareStatement(sql);
	         ps.setString(1, dname);
	         rs=ps.executeQuery();
	         RoletreeDTO dto = null;
	         ArrayList<RoletreeDTO> arr=new ArrayList<RoletreeDTO>();
	         while(rs.next()) {
	            int eidx = rs.getInt("eidx");
	            String name=rs.getString("name");
	            int grade=rs.getInt("grade");
	            dto = new RoletreeDTO();
	            dto.setEidx(eidx);
	            dto.setName(name);
	            dto.setGrade(grade);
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
	   /**각 사원의 인사정보 불러오기 메서드*/
	   public ArrayList<RoletreeDTO> empInfo(String name_s, int eidx){
	      try {
	         conn=com.softicecream.db.SoftIceCreamDB.getCon();
	         
	         String sql="select eidx, name, dname, grade, tel, email, myphoto, myself "
	               + "from emp, dept "
	               + "where emp.deptno=dept.deptno and name=? and eidx=?";
	         
	         ps=conn.prepareStatement(sql);
	         ps.setString(1, name_s);
	         ps.setInt(2, eidx);
	         rs=ps.executeQuery();
	         
	         ArrayList<RoletreeDTO> arr=new ArrayList<RoletreeDTO>();
	         while(rs.next()) {
	            eidx=rs.getInt("eidx");
	            String name=rs.getString("name");
	            String dname=rs.getString("dname");
	            int grade=rs.getInt("grade");
	            String tel=rs.getString("tel");
	            String email=rs.getString("email");
	            String myphoto=rs.getString("myphoto");
	            String myself=rs.getString("myself");
	            
	            RoletreeDTO dto=new RoletreeDTO(eidx, name, dname, grade, tel, email, myphoto, myself);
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
	
	/**각 부서별 인원수 구하기 메서드*/
	public int empCount(String dname) {
		try {
			conn=com.softicecream.db.SoftIceCreamDB.getCon();
			
			String sql="select count(*) from emp "
					+ "where deptno=(select deptno from dept where dname=?)";
			
			ps=conn.prepareStatement(sql);
			ps.setString(1, dname);
			rs=ps.executeQuery();
			rs.next();
			int deptcount=rs.getInt(1);
			
			return deptcount;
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
	   

}
