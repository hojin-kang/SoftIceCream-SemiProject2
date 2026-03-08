package com.softicecream.databoard;

import java.sql.*;
import java.util.*;
public class DataBoardReplyDAO {
	Connection conn;
	PreparedStatement ps;
	ResultSet rs;
	
	
	// 자료실 게시판 작성자 넣기
	public int insertDataBoard(DataBoardReplyDTO ddto) {
		try {
			conn= com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "INSERT INTO board_reply(bnum, bridx, title, content, writer, writedate, readnum, fname) VALUES(3, board_reply_bridx.nextval, ?, ?, ?, SYSDATE, 0, ?)";
			ps = conn.prepareStatement(sql);
			ps.setString(1, ddto.getTitle());
			ps.setString(2, ddto.getContent());
			ps.setString(3, ddto.getWriter());
			ps.setString(4, ddto.getFname());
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
	public int dataBoardCnt(int bnum, String input, String search) {
		try {
			conn =com.softicecream.db.SoftIceCreamDB.getCon();
			String sql="SELECT count(*) FROM board_reply WHERE bnum = ? AND "+input +" LIKE ?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, bnum);
			ps.setString(2, "%"+search+"%");
			rs=ps.executeQuery();
			int count =0;
			if(rs.next()) {
				count = rs.getInt(1);
			}
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps !=null)ps.close();
				if(conn !=null)conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	public ArrayList<DataBoardReplyDTO> dataBoardList(int currentPage, int listSize, int bnum, String input, String search){
		try {
			ArrayList<DataBoardReplyDTO> list = new ArrayList<>();
			DataBoardReplyDTO ddto = null;
			conn=com.softicecream.db.SoftIceCreamDB.getCon();
			int start = (currentPage-1)*listSize+1;
			int end = currentPage*listSize;
			String sql="SELECT *"
					 + "FROM (SELECT rownum as rnum, a.* FROM (SELECT * FROM board_reply WHERE bnum =? and "+ input +" LIKE ? ORDER BY bridx desc)a )b WHERE ? <= rnum AND rnum <= ?";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, bnum);
			ps.setString(2, "%"+search+"%");
			ps.setInt(3, start);
			ps.setInt(4, end);
			rs=ps.executeQuery();
			if(rs.next()) {
				do {
					int bridx=rs.getInt("bridx");
					String title=rs.getString("title");
					String content=rs.getString("content");
					String writer=rs.getString("writer");
					String writedate=rs.getString("writedate");
					int readnum = rs.getInt("readnum");
					String fname = rs.getString("fname");
					ddto = new DataBoardReplyDTO(bnum, bridx, title, content, writer, writedate, readnum, fname);
					list.add(ddto);
				}while(rs.next());
			}
			return list;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs !=null)rs.close();
				if(ps !=null)ps.close();
				if(conn !=null)conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	public int updateReadNumByBoardReplyContent(int bridx) {
		try {
			String sql="UPDATE board_reply SET readnum = readnum+1 WHERE bridx = ?";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, bridx);
			int count = ps.executeUpdate();
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps !=null) ps.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	
	//게시판 내용 관련 메서드
	public int deleteDataBoardReplyContent(int bridx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql= "DELETE FROM board_reply WHERE bridx =?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, bridx);
			int count=ps.executeUpdate();
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null) ps.close();
				if(conn !=null) conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	public int dataBoardUpdateContent(int bridx, String content, String fname) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql= "UPDATE board_reply SET writedate=SYSDATE, content=?, fname=? WHERE bridx = ?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, content);
			ps.setString(2, fname);
			ps.setInt(3, bridx);
			int count = ps.executeUpdate();
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null)ps.close();
				if(conn !=null)conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	public DataBoardReplyDTO dataBoardReplyContent(int bridx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			updateReadNumByBoardReplyContent(bridx);
			String sql="SELECT * FROM board_reply WHERE bridx = ?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, bridx);
			rs = ps.executeQuery();
			DataBoardReplyDTO dbto = null;
			if(rs.next()) {
				String title = rs.getString("title");
				String content = rs.getString("content");
				String writer = rs.getString("writer");
				String writedate = rs.getString("writedate");
				int readnum = rs.getInt("readnum");
				String fname = rs.getString("fname");
				
				dbto = new DataBoardReplyDTO(3, bridx, title, content, writer, writedate, readnum, fname);
			}
			return dbto;
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs !=null) rs.close();
				if(ps !=null) ps.close();
				if(conn !=null) conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}
	
	
}
