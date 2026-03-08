package com.softicecream.mail;

import java.util.*;

import java.sql.*;
import java.sql.Date;

public class MailDAO {

	private Connection conn;
	private PreparedStatement ps;
	private ResultSet rs;
	
	/* 메일 전송 관련 메서드 */
	public int mailInsert(MailDTO dto) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "insert into mail values(mail_idx.nextval,?,?,?,?,sysdate,?,'안읽음','N','N')";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, dto.getReceiverno());
			ps.setString(2, dto.getMtitle());
			ps.setString(3, dto.getMcontent());
			ps.setInt(4, dto.getSenderno());
			ps.setString(5, dto.getMfname());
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
	
	/* 받은 메일함 관련 메서드 */
	public ArrayList<MailDTO> mailList(int receiverno, int cp, int listSize, String option, String searchContent){
		try {
		conn = com.softicecream.db.SoftIceCreamDB.getCon();
		int start = (cp-1)*listSize+1;
		int last = cp*listSize;
		if(option == null || option.equals("")){
			String sql = "SELECT * "
			           + "FROM ("
			           + "    SELECT ROWNUM as rnum, a.* "
			           + "    FROM ("
			           + "        SELECT m.*, e.name "
			           + "        FROM mail m "
			           + "        JOIN emp e ON m.senderno = e.eidx "
			           + "        WHERE receiverno=? "
			           + "        ORDER BY m.mail_idx DESC "
			           + "    ) a "
			           + "    WHERE ROWNUM <= ? "
			           + ") "
			           + "WHERE rnum >= ? ";
			/*
			 * 메일 테이블에서 받은 사람 번호가 파라미터값과 같은 메일을 가져오고,
			 * 보낸 사람 이름을 emp 테이블에서 JOIN하여 가져온 후, 가장 최근 메일부터 정렬한다.
			 * 그 결과에 Oracle 행 번호를 붙이고, 이번 페이지에서 보여줄 상한과 하한 범위만 잘라서 최종적으로 화면에 표시한다.
			 * */
			ps = conn.prepareStatement(sql);
		}else {
			String sql = "SELECT * "
			           + "FROM ("
			           + "    SELECT ROWNUM as rnum, a.* "
			           + "    FROM ("
			           + "        SELECT mail.*, emp.name AS name "
			           + "        FROM mail "
			           + "        JOIN emp ON mail.senderno = emp.eidx "
			           + "        WHERE receiverno=? and "+option+" like '%"+searchContent+"%' "
			           + "        ORDER BY mail.mail_idx DESC "
			           + "    ) a "
			           + "    WHERE ROWNUM <= ? "
			           + ") "
			           + "WHERE rnum >= ? ";
			ps = conn.prepareStatement(sql);
		}
		ps.setInt(1, receiverno);
		ps.setInt(2, last);
		ps.setInt(3, start);
		rs = ps.executeQuery();
		ArrayList<MailDTO> arr = new ArrayList<>();
		MailDTO dto = null;
		while(rs.next()) {
			int mail_idx = rs.getInt("mail_idx");
			String mtitle = rs.getString("mtitle");
			String mcontent = rs.getString("mcontent");
			int senderno = rs.getInt("senderno");
			Date mwritedate = rs.getDate("mwritedate");
			String mfname = rs.getString("mfname");
			String name = rs.getString("name");
			String mstatus = rs.getString("mstatus");
			String receiver_delete = rs.getString("receiver_delete");
			String sender_delete = rs.getString("sender_delete");
			
			dto = new MailDTO(mail_idx, receiverno, mtitle, mcontent, senderno, mwritedate, mfname, mstatus, receiver_delete, sender_delete, name);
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
	
	/* receiverno의 메일 총 개수 구하는 로직 */
	public int mailTotalCnt(int receiverno, String option, String searchContent) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			if(option == null || option.equals("")) {
				String sql = "SELECT count(*) FROM mail WHERE receiverno=?";
				ps = conn.prepareStatement(sql);
			}else {
				String sql = "SELECT count(*) FROM mail WHERE receiverno=? AND "+option+" like '%"+searchContent+"%'";
				ps = conn.prepareStatement(sql);
			}
			ps.setInt(1, receiverno);
			rs = ps.executeQuery();
			int count = 0;
			if(rs.next()) {
				count = rs.getInt(1);
			}
			return count;
		}catch(Exception e){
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
	
	/* 보낸사람 기준 총 갯수 */
	public int mailSenderTotalCnt(int receiverno) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT count(*) FROM mail WHERE senderno=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, receiverno);
			rs = ps.executeQuery();
			int count = 0;
			if(rs.next()) {
				count = rs.getInt(1);
			}
			return count;
		}catch(Exception e){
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
	
	/* ===========================받은 메일함 삭제 관련==================================== */
	/* 받은 메일함 삭제를 눌렀을때 상태 먼저 변경해주기 */
	public void mailReceiverDel(String[] arr) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE mail SET receiver_delete='Y' WHERE mail_idx=?";
			ps = conn.prepareStatement(sql);
			for(int i=0; i<arr.length; i++) {
				ps.setInt(1, Integer.parseInt(arr[i]));
				ps.executeUpdate();
			}
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			try {
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/* 삭제 관련 메서드 */
	public int mailDelete(String[] arr) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "DELETE FROM mail WHERE receiver_delete='Y' and mail_idx=?";
			ps = conn.prepareStatement(sql);
			int count = 0;
			for(int i=0; i<arr.length; i++) {
				ps.setInt(1, Integer.parseInt(arr[i]));
				count += ps.executeUpdate();
			}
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
	
	/*===========================보낸 메일함 삭제 관련==================================*/
	/* 보낸 메일함 삭제를 눌렀을때 상태만 Y로변경해주기 */
	public int mailSenderUpdate(String[] arr) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE mail SET sender_delete='Y' WHERE mail_idx=?";
			ps = conn.prepareStatement(sql);
			int count = 0;
			for(int i=0; i<arr.length; i++) {
				ps.setInt(1, Integer.parseInt(arr[i]));
				count += ps.executeUpdate();
			}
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
	
	/* ==================================================================================================== */
	/* --idx값을 기준으로 모든 mail 테이블 조회  */
	public MailDTO mailIdxSelect(int mailIdx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			mstatusUpdate(mailIdx);
			String sql = "SELECT * FROM mail WHERE mail_idx=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, mailIdx);
			rs = ps.executeQuery();
			MailDTO dto = new MailDTO();
			while(rs.next()) {
				dto.setMtitle(rs.getString("mtitle"));
				dto.setMcontent(rs.getString("mcontent"));
				dto.setMwritedate(rs.getDate("mwritedate"));
				dto.setMfname(rs.getString("mfname"));
			}
			return dto;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	// 보낸사람 조회{
	public MailDTO mailSenderSel(int mailIdx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT name,email FROM "
					   + "(SELECT senderno FROM mail WHERE mail_idx=?) a, emp "
					   + "WHERE eidx = senderno";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, mailIdx);
			rs = ps.executeQuery();
			MailDTO dto = new MailDTO();
			while(rs.next()) {
				dto.setSenderemail(rs.getString("email"));
				dto.setName(rs.getString("name"));
			}
			return dto;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	// 받는 사람 조회
	public MailDTO mailReceiverSel(int mailIdx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT name,email  FROM "
				       + "(SELECT receiverno FROM mail WHERE mail_idx=?) a, emp "
					   + "WHERE eidx = receiverno";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, mailIdx);
			rs = ps.executeQuery();
			MailDTO dto = new MailDTO();
			while(rs.next()) {
				dto.setReceiveremail(rs.getString("email"));
				dto.setReceivername(rs.getString("name"));
			}
			return dto;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/* 보낸사람, 받는사람의 이메일 동시에 조회하기 처음엔 위에처럼 했지만 이렇게 바꿈 */
	public MailDTO getTotalSenderReceiverEmail(int mailidx) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "select email as receiveremail, b.* from "
					   + "(select email as senderemail, a.* "
					   + "from (select * from mail where mail_idx=?) a, emp "
					   + "where senderno = eidx)b, emp "
					   + "where receiverno = eidx";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, mailidx);
			rs = ps.executeQuery();
			MailDTO dto = new MailDTO();
			if(rs.next()) {
				dto.setMtitle(rs.getString("mtitle"));
				dto.setMcontent(rs.getString("mcontent"));
				dto.setMwritedate(rs.getDate("mwritedate"));
				dto.setMstatus(rs.getString("mstatus"));
				dto.setReceiveremail(rs.getString("receiveremail"));
				dto.setSenderemail(rs.getString("senderemail"));
				dto.setMfname(rs.getString("mfname"));
			}
			return dto;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	
	/* ==================================================================================================== */
	
	/* 제목 클릭 시 상태수정 관련 메서드 */
	public int mstatusUpdate(int mailIdx) {
		try {
			String sql = "update mail set mstatus='읽음' where mail_idx=?";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, mailIdx);
			int count = ps.executeUpdate();
			return count;
		}catch(Exception e) {
			e.printStackTrace();
			return -1;
		}finally {
			try {
				if(ps!=null) ps.close();
			}catch(Exception e2) {}
		}
	}
	
	public int mstatusCnt(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT count(*) FROM mail WHERE mstatus='안읽음' and receiverno=("
				 	   + "SELECT eidx FROM emp WHERE id=?)";
			ps=conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			int count = 0;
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
	/* 상단 두개 불러오는 메서드 */
	public ArrayList<MailDTO> mlistTop2(String id){
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT * "
			           + "FROM ("
			           + "    SELECT ROWNUM rnum, a.* "
			           + "    FROM ("
			           + "        SELECT m.*, e.name "
			           + "        FROM mail m "
			           + "        JOIN emp e ON m.senderno = e.eidx "
			           + "        WHERE receiverno=(select eidx from emp where id=?) "
			           + "        ORDER BY m.mail_idx DESC "
			           + "    ) a "
			           + "    WHERE ROWNUM <= 2 "
			           + ") "
			           + "WHERE rnum >= 1 ";
			ps=conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			ArrayList<MailDTO> arr = new ArrayList<>();
			MailDTO dto = null;
			while(rs.next()) {
				String mtitle = rs.getString("mtitle");
				String name = rs.getString("name");
				Date mwritedate = rs.getDate("mwritedate");
				
				dto = new MailDTO();
				dto.setMtitle(mtitle);
				dto.setMwritedate(mwritedate);
				dto.setName(name);
				
				arr.add(dto);
			}
			return arr;
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}finally {
			try {
				if(rs!=null)rs.close();
				if(ps!=null) ps.close();
				if(conn!=null) conn.close();
			}catch(Exception e2) {}
		}
	}
	
	/* id로 senderno 받아오는 메서드 */
	public int getSenderno(String search, String option, String searchContent) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			if(option == null || option.equals("")) {
				String sql = "SELECT count(*) FROM mail WHERE senderno = (select eidx from emp where id =?) and sender_delete='N'";
				ps = conn.prepareStatement(sql);
			}else if(option.equals("mtitle")){
				String sql = "SELECT count(*) FROM mail WHERE senderno = (select eidx from emp where id =?) and sender_delete='N' and "+option+" like '%"+searchContent+"%'";
				ps = conn.prepareStatement(sql);
			}else if(option.equals("name")) {
				String sql = "select count(*) from "
					       + "(select receiverno from mail where senderno= (select eidx from emp where id = ?)and sender_delete='N') b, emp "
						   + "where "+option+" like '%"+searchContent+"%' and receiverno = eidx";
				ps = conn.prepareStatement(sql);
			}
			ps.setString(1, search);
			rs = ps.executeQuery();
			int count = 0;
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
				if(ps!=null)ps.close();
				if(conn!=null)conn.close();
			}catch(Exception e2) {}
		}
	}
	
	
	/* 보낸 메일함 관련 메서드 */
	public ArrayList<MailDTO> mailSentList(String id, int listSize, int cp, String option, String searchContent){
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			int start = (cp-1)*listSize+1;
			int last = cp*listSize;
			if(option == null || option.equals("")) {
				String sql = 
						"select a.*, name "
					  + "from (select mail.*, rownum as rnum from mail where senderno = (select eidx from emp where id=?) AND sender_delete='N' order by mail_idx desc) a, emp "
					  + "where receiverno = eidx and rnum between ? and ?";
				ps = conn.prepareStatement(sql); 
				ps.setString(1, id);
				ps.setInt(2, start);
				ps.setInt(3, last);
			}else {
				if(start == 1) {
					String sql = 
							"select a.*, name, rownum "
							+ "from (select mail.* from mail where senderno = (select eidx from emp where id=?) AND sender_delete='N' order by mail_idx desc) a, emp "
							+ "where receiverno = eidx AND "+option+" like '%"+searchContent+"%' AND rownum between ? and ?";
					ps = conn.prepareStatement(sql);
					ps.setString(1, id);
					ps.setInt(2, start);
					ps.setInt(3, last);
				}else if(start>=11) {
					String sql = 
							"select a.*, name "
							+ "from (select mail.*, rownum as rnum from mail where senderno = (select eidx from emp where id=?) AND sender_delete='N' AND rownum<=? order by mail_idx desc) a, emp "
							+ "where receiverno = eidx AND "+option+" like '%"+searchContent+"%' AND rnum>=?";
					ps = conn.prepareStatement(sql);
					ps.setString(1, id);
					ps.setInt(2, last);
					ps.setInt(3, start);
				}

			}
			rs = ps.executeQuery();
			ArrayList<MailDTO> arr = new ArrayList<>();
			MailDTO dto = null;
			while(rs.next()) {
				dto = new MailDTO();
				dto.setName(rs.getString("name"));
				dto.setMailidx(rs.getInt("mail_idx"));
				dto.setMtitle(rs.getString("mtitle"));
				dto.setMwritedate(rs.getDate("mwritedate"));
				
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
}

