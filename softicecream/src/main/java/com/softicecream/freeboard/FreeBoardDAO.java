package com.softicecream.freeboard;

import java.sql.*;
import java.sql.Date;
import java.util.*;

public class FreeBoardDAO {
	
	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;

	
	public FreeBoardDAO() {
		// TODO Auto-generated constructor stub
	}
	
	/* 게시판 글쓰기 관련 메서드 */
	public int boardWriter(FreeBoardDTO dto) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "insert into board_reply values(?, board_reply_bridx.nextval, ?, ?, ?, sysdate, 0, ?)";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, dto.getBnum());
			ps.setString(2, dto.getTitle());
			ps.setString(3, dto.getContent());
			ps.setString(4, dto.getWriter());
			ps.setString(5, dto.getFname());
			int count = ps.executeUpdate();
			return count;
		}catch(Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/* 게시판 리스트 출력 관련 메서드 */
	public ArrayList<FreeBoardDTO> boardList(int bnum, int cp, int listSize, String option, String searchContent){
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			int start = (cp-1)*listSize+1;
			int last = cp*listSize;
			if(option == null || option.equals("")) {
				String sql = "SELECT * FROM "
						+ "(SELECT rownum as rnum, a.* FROM "
						+ "(SELECT * FROM board_reply WHERE bnum=? order by bridx desc) a) b "
						+ "WHERE rnum >= ? and rnum <= ?";
				ps = conn.prepareStatement(sql);
			}else {
				String sql = "SELECT * FROM "
						+ "(SELECT rownum as rnum, a.* FROM "
						+ "(SELECT * FROM board_reply WHERE bnum=? AND "+option+" like '%"+searchContent+"%' order by bridx desc) a) b "
						+ "WHERE rnum >= ? and rnum <= ?";
				ps = conn.prepareStatement(sql);
			}
			ps.setInt(1, bnum);
			ps.setInt(2, start);
			ps.setInt(3, last);
			rs = ps.executeQuery();
			ArrayList<FreeBoardDTO> arr = new ArrayList<>();
			while(rs.next()) {
				int bridx = rs.getInt("bridx");
				String title = rs.getString("title");
				String content = rs.getString("content");
				String writer = rs.getString("writer");
				Date writedate = rs.getDate("writedate");
				int readnum = rs.getInt("readnum");
				String fname = rs.getString("fname");
				
				FreeBoardDTO dto = new FreeBoardDTO(bnum, bridx, title, content, writer, writedate, readnum, fname);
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
	
	/* 페이징을 위해 총 데이터값 totalCnt 받아오는 메서드 */
	public int getTotalCnt(int bnum, String option, String searchContent) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			if(option == null || option.equals("")) {
				String sql = "SELECT count(*) FROM board_reply WHERE bnum=?";
				ps = conn.prepareStatement(sql);
			}else {
				String sql = "SELECT count(*) FROM board_reply WHERE bnum=? AND "+option+" like %"+searchContent+"%";
				ps = conn.prepareStatement(sql);
			}
			ps.setInt(1, bnum);
			rs = ps.executeQuery();
			int count=0;
			if(rs.next()) {
				count = rs.getInt(1);
			}
			return count;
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
	
	/* 제목 클릭시 bridx값으로 정보 가져오는 메서드 */
	public FreeBoardDTO selTitleList(int bridx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT * FROM board_reply WHERE bridx=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, bridx);
			rs = ps.executeQuery();
			FreeBoardDTO dto = new FreeBoardDTO();
			while(rs.next()) {
				dto.setTitle(rs.getString("title"));
				dto.setWriter(rs.getString("writer"));
				dto.setContent(rs.getString("content"));
				dto.setWritedate(rs.getDate("writedate"));
				dto.setReadnum(rs.getInt("readnum"));
				dto.setFname(rs.getString("fname"));
			}
			return dto;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null) rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {
				
			}
		}
	}
	
	/* 수정 관련 메서드 */
	public int boardUpdate(int bridx, String content, String fname, String title, String writer) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE board_reply SET writer=?, title=?, content=?, fname=? WHERE bridx=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, writer);
			ps.setString(2, title);
			ps.setString(3, content);
			ps.setString(4, fname);
			ps.setInt(5, bridx);
			int count = ps.executeUpdate();
			return count;
		}catch(Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/* 삭제 관련 메서드 */
	public int boardDelete(int bridx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "DELETE FROM board_reply WHERE bridx=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, bridx);
			int count = ps.executeUpdate();
			return count;
		}catch(Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/* 조회수 관련 메서드 */
	public void readNum(int readnum, int bridx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "update board_reply set readnum=? where bridx=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, readnum);
			ps.setInt(2, bridx);
			ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
}
