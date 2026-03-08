package com.softicecream.worklog;
import java.sql.*;
import java.util.ArrayList;

public class WorkLogDAO {
	Connection conn;
	PreparedStatement ps;
	ResultSet rs;
	public WorkLogDAO() {
		
	}
	public boolean workTimeCheck(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="SELECT intime from worktime WHERE eidx=(SELECT eidx FROM emp WHERE id = ?) AND TRUNC(SYSDATE) = TRUNC(intime)";
			ps=conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();

			return rs.next();
		}catch(Exception e) {
			e.printStackTrace();
			return false;
		}finally {
			try {
				if(rs !=null) rs.close();
				if(ps!=null) ps.close();
				if(conn !=null)conn.close();
			}catch(Exception e2) {
				
			}
		}
	}
	/** 일자별 출/퇴 현황 조회**/
	public ArrayList<WorkLogDTO> yearByMonthWorkTimeList(String id, int year, int month){
		try {
			conn =com.softicecream.db.SoftIceCreamDB.getCon();
			ArrayList<WorkLogDTO> list = new ArrayList<>();
			String sql ="SELECT * FROM worktime WHERE eidx=(SELECT eidx FROM emp WHERE id = ?) AND to_number(to_char(intime, 'mm')) = ? AND to_number(to_char(intime,'yyyy')) = ? ORDER BY intime DESC";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			ps.setInt(2, month);
			ps.setInt(3, year);
			rs = ps.executeQuery();
			while(rs.next()) {
				int eidx=rs.getInt("eidx");
				String intime=rs.getString("intime");
				String outtime=rs.getString("outtime");
				WorkLogDTO wdto = new WorkLogDTO(eidx, intime, outtime);		
				list.add(wdto);
			}
			return list;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null)ps.close();
				if(conn !=null) conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	} 
	/** 출근 시간 / 퇴근 시간 조회 **/
	public ArrayList<WorkLogDTO> workTime(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			ArrayList<WorkLogDTO> list = new ArrayList<>();
			String sql="SELECT eidx, to_char(intime, 'yyyy-mm-dd') as intimedate, to_char(intime, 'hh24:mi:ss') as intime, to_char(outtime, 'hh24:mi:ss') as outtime FROM worktime WHERE eidx=(SELECT eidx FROM emp WHERE id = ?) AND TRUNC(intime) in(TRUNC(SYSDATE)-1, TRUNC(SYSDATE)) ORDER BY intime DESC";
			ps=conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			while(rs.next()) {
				int eidx = rs.getInt("eidx");
				String intimedate = rs.getString("intimedate");
				String intime = rs.getString("intime");
				String outtime = rs.getString("outtime");
				WorkLogDTO wdto = new WorkLogDTO(eidx, intimedate, intime, outtime);
				list.add(wdto);
			}
			return list;
		}catch(Exception e) {
			return null;
		}finally {
			try {
				if(rs !=null) rs.close();
				if(ps!=null) ps.close();
				if(conn !=null)conn.close();
			}catch(Exception e2) {
				
			}
		}
	}
	/** 출근 찍기 메서드 **/
	public int workIn(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="INSERT INTO worktime(eidx, intime) VALUES((SELECT eidx FROM emp WHERE id= ?), SYSDATE)";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			int count = ps.executeUpdate();
			
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps !=null) ps.close();
				if(conn !=null) conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	
	/** 퇴근 찍기 메서드 **/
	public int workOut(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="UPDATE worktime SET outtime = SYSDATE WHERE eidx = (SELECT eidx FROM emp WHERE id = ?) AND TRUNC(SYSDATE) = TRUNC(intime)";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			int count = ps.executeUpdate();
			
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps !=null) ps.close();
				if(conn !=null) conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	
	   public WorkLogDTO todayWorkTime(String id) {
		      try {
		         conn = com.softicecream.db.SoftIceCreamDB.getCon();
		         WorkLogDTO list = new WorkLogDTO();
		         String sql="SELECT eidx, to_char(intime, 'yyyy-mm-dd') as intimedate, to_char(intime, 'hh24:mi:ss') as intime, to_char(outtime, 'hh24:mi:ss') as outtime "
		               + "FROM worktime WHERE eidx=(SELECT eidx FROM emp WHERE id = ?) AND TRUNC(intime) = TRUNC(SYSDATE) ORDER BY intime DESC";
		         ps=conn.prepareStatement(sql);
		         ps.setString(1, id);
		         rs = ps.executeQuery();
		         WorkLogDTO wdto = null;
		         while(rs.next()) {
		            int eidx = rs.getInt("eidx");
		            String intimedate = rs.getString("intimedate");
		            String intime = rs.getString("intime");
		            String outtime = rs.getString("outtime");
		            wdto = new WorkLogDTO(eidx, intimedate, intime, outtime);
		         }
		         return wdto;
		      }catch(Exception e) {
		         return null;
		      }finally {
		         try {
		            if(rs !=null) rs.close();
		            if(ps!=null) ps.close();
		            if(conn !=null)conn.close();
		         }catch(Exception e2) {
		            
		         }
		      }
		   }
}
