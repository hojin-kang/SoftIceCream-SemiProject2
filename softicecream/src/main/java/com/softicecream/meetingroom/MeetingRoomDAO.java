package com.softicecream.meetingroom;

import java.util.*;
import java.sql.*;

public class MeetingRoomDAO {

	Connection conn;
	PreparedStatement ps;
	ResultSet rs;
	
	public MeetingRoomDAO() {
		// TODO Auto-generated constructor stub
	}
	public int bookingAdd(MeetingRoomDTO dto, String st, String et) {
		try {
			conn=com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="insert into booking values "
					+ "(bk_bkidx.nextval,?, TO_DATE(?, 'YYYY-MM-DD HH24:MI'), TO_DATE(?, 'YYYY-MM-DD HH24:MI'), ?, 'Y', ?)";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, dto.getEidx());
			ps.setString(2, st);
			ps.setString(3, et);
			ps.setString(4, dto.getPurpose());
			ps.setString(5, dto.getMrname());
			int count=ps.executeUpdate();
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
	
	public boolean bookingTime(String st, String et, String mrname) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT * FROM booking where "
					+ "TO_DATE(?, 'YYYY-MM-DD HH24:MI') between start_time AND end_time AND mrname=? "
					+ "or "
					+ "TO_DATE(?, 'YYYY-MM-DD HH24:MI') between start_time AND end_time AND mrname=? "
					+ "or "
					+ "TO_DATE(?, 'YYYY-MM-DD HH24:MI') < start_time and TO_DATE(?, 'YYYY-MM-DD HH24:MI') > end_time  AND mrname=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, st);
			ps.setString(2, mrname);
			ps.setString(3, et);
			ps.setString(4, mrname);
			ps.setString(5, st);
			ps.setString(6, et);
			ps.setString(7, mrname);
			rs = ps.executeQuery();
			return rs.next();
 		}catch(Exception e) {
			e.printStackTrace();
			return false;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}

	public ArrayList<MeetingRoomDTO> bookingSel() {
		try {
			autoDelete();
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "select p.*,sysdate from "
		               + "(select * from booking b jOIN emp e ON b.eidx=e.eidx JOIN dept d ON e.deptno = d.deptno "
		               + "where start_time = "
		               + "                    (select min(start_time) "
		               + "                     from booking "
		               + "                     where sysdate between start_time and end_time and mrname=? "
		               + "                     ) OR start_time = "
		               + "                      (select min(start_time) "
		               + "                         from booking "
		               + "                       where sysdate < start_time and mrname=?)) p "
		               + "where mrname=?";
			ps = conn.prepareStatement(sql);
			ArrayList<MeetingRoomDTO> arr = new ArrayList<MeetingRoomDTO>();
			String[] list = new String[4];
			list[0] = "A";
			list[1] = "B";
			list[2] = "C";
			list[3] = "D";
			for(int i=0; i<list.length; i++) {
				ps.setString(1, list[i]);
				ps.setString(2, list[i]);
				ps.setString(3, list[i]);
				rs = ps.executeQuery();
				
				if(rs.next()) {
					String mrname = rs.getString("mrname");
					String name = rs.getString("name");
					String start_time = rs.getString("start_time");
					String end_time = rs.getString("end_time");
					String dname = rs.getString("dname");
					String mstatus = rs.getString("mrstatus");
					String sd = rs.getString("sysdate");

					if(!sd.substring(0, 10).equals(start_time.substring(0, 10))) {
						MeetingRoomDTO dto = null;
						arr.add(dto);
					}else {
						MeetingRoomDTO dto = new MeetingRoomDTO(mrname, mstatus, start_time, end_time, name, dname);
						arr.add(dto);
					}
				}else {
					MeetingRoomDTO dto = null;
					arr.add(dto);
				}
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
	
	public int bookingUpdate(String oo) {
		try {
			conn=com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="update booking set ? ";//틀 
			ps=conn.prepareStatement(sql);
			ps.setString(1, oo);		
			int count=ps.executeUpdate();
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
	public int autoDelete() {
	      try {
	         conn=com.softicecream.db.SoftIceCreamDB.getCon();
	         String sql="delete from booking "
	               + "where end_time < sysdate";
	         ps=conn.prepareStatement(sql);
	         int count=ps.executeUpdate();      
	         return count;
	      } catch (Exception e) {
	         e.printStackTrace();
	         return -1;
	      }finally {
	         try {
	            //이따 닫을거임
	            if(ps!=null)ps.close();
	            if(conn!=null)conn.close();
	         }catch (Exception e) {
	            // TODO: handle exception
	         }
	      }
	      
	   }
	
	public ArrayList<MeetingRoomDTO> AroomStatus(){
		try {
			autoDelete();
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "select name, mrname, start_time, end_time, dname, mrstatus, purpose "
					   + "from booking b jOIN emp e ON b.eidx=e.eidx JOIN dept d ON e.deptno = d.deptno "
					   + "where mrname='A' order by start_time asc";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			ArrayList<MeetingRoomDTO> arr = new ArrayList<>();
			MeetingRoomDTO dto = null;
			while(rs.next()) {
				String mrname = rs.getString("mrname");
				String name = rs.getString("name");
				String start_time = rs.getString("start_time");
				String end_time = rs.getString("end_time");
				String dname = rs.getString("dname");
				String purpose = rs.getString("purpose");
				dto = new MeetingRoomDTO(mrname, purpose, start_time, end_time, name, dname,0);
				arr.add(dto);
				
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	public ArrayList<MeetingRoomDTO> BroomStatus(){
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "select name, mrname, start_time, end_time, dname, mrstatus, purpose "
					   + "from booking b jOIN emp e ON b.eidx=e.eidx JOIN dept d ON e.deptno = d.deptno "
					   + "where mrname='B' order by start_time asc";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			ArrayList<MeetingRoomDTO> arr = new ArrayList<>();
			MeetingRoomDTO dto = null;
			while(rs.next()) {
				String mrname = rs.getString("mrname");
				String name = rs.getString("name");
				String start_time = rs.getString("start_time");
				String end_time = rs.getString("end_time");
				String dname = rs.getString("dname");
				String purpose = rs.getString("purpose");
				dto = new MeetingRoomDTO(mrname, purpose, start_time, end_time, name, dname,0);
				arr.add(dto);
				
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	public ArrayList<MeetingRoomDTO> CroomStatus(){
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "select name, mrname, start_time, end_time, dname, mrstatus, purpose "
					   + "from booking b jOIN emp e ON b.eidx=e.eidx JOIN dept d ON e.deptno = d.deptno "
					   + "where mrname='C' order by start_time asc";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			ArrayList<MeetingRoomDTO> arr = new ArrayList<>();
			MeetingRoomDTO dto = null;
			while(rs.next()) {
				String mrname = rs.getString("mrname");
				String name = rs.getString("name");
				String start_time = rs.getString("start_time");
				String end_time = rs.getString("end_time");
				String dname = rs.getString("dname");
				String purpose = rs.getString("purpose");
				dto = new MeetingRoomDTO(mrname, purpose, start_time, end_time, name, dname, 0);
				arr.add(dto);
				
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	public ArrayList<MeetingRoomDTO> DroomStatus(){
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "select name, mrname, start_time, end_time, dname, mrstatus, purpose "
					   + "from booking b jOIN emp e ON b.eidx=e.eidx JOIN dept d ON e.deptno = d.deptno "
					   + "where mrname='D' order by start_time asc";
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			ArrayList<MeetingRoomDTO> arr = new ArrayList<>();
			MeetingRoomDTO dto = null;
			while(rs.next()) {
				String mrname = rs.getString("mrname");
				String name = rs.getString("name");
				String start_time = rs.getString("start_time");
				String end_time = rs.getString("end_time");
				String dname = rs.getString("dname");
				String purpose = rs.getString("purpose");
				dto = new MeetingRoomDTO(mrname, purpose, start_time, end_time, name, dname,0);
				arr.add(dto);
				
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
}
