package com.softicecream.emp;

import java.sql.*;
import java.util.*;

public class EmployeeDAO {
	Connection conn;
	PreparedStatement ps;
	ResultSet rs;
	public final static int ERROR = -1;

	public EmployeeDAO() {

	}

	/* 회원가입 관련 메서드 */
	public int InsertEmployee(EmployeeDTO edto) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "INSERT INTO emp(eidx, id, pw, name, email, grade, tel, addr, myphoto, estatus, deptno, role) VALUES(emp_eidx.nextval, ?, ?, ?, ?, 6, ?, ?, 'defaultProfile.png', '대기', 0, 0)";
			ps = conn.prepareStatement(sql);
			ps.setString(1, edto.getId());
			ps.setString(2, com.softicecream.security.JavaDataSequrModule.getSHA256(edto.getPw()));
			ps.setString(3, edto.getName());
			ps.setString(4, edto.getEmail());
			ps.setString(5, edto.getTel());
			ps.setString(6, edto.getAddr());
			int count = ps.executeUpdate();

			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return ERROR;
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	/** 관리자용 메서드 **/
	// 사원 목록 조회
	public ArrayList<EmployeeDTO> getEmpList(String id, int allCurrentPage, int listSize) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			ArrayList<EmployeeDTO> arr = new ArrayList<>();
			int start = (allCurrentPage - 1) * listSize + 1;
			int end = allCurrentPage * listSize;
			String sql = "SELECT a.* FROM (SELECT rownum as rnum, emp.* FROM emp, dept WHERE emp.deptno = dept.deptno and id != ? order by eidx desc)a WHERE rnum >= ? and rnum <= ?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			ps.setInt(2, start);
			ps.setInt(3, end);
			rs = ps.executeQuery();
			while (rs.next()) {
				EmployeeDTO dto = new EmployeeDTO();
				dto.setEidx(rs.getInt("eidx"));
				dto.setId(rs.getString("id"));
				dto.setTel(rs.getString("tel"));
				dto.setAddr(rs.getString("addr"));
				dto.setName(rs.getString("name"));
				dto.setEmail(rs.getString("email"));
				dto.setRole(rs.getString("role"));
				dto.setGrade(rs.getString("grade"));
				dto.setDeptno(rs.getInt("deptno"));
				dto.setEstatus(rs.getString("estatus"));
				arr.add(dto);
			}
			return arr;
		} catch (Exception e) {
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
			}
		}
	}

	// 사원 가입 승인
	public int adminEmpRoleAndDeptUpdate(int eidx, String grade, String role, int deptno) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE emp SET grade=? ,role = ?, deptno = ?, estatus='완료' WHERE eidx=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, eidx);
			ps.setString(2, grade);
			ps.setString(3, role);
			ps.setInt(4, deptno);
			return ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}

	// 사원 선택 수정
	public int empListUpdate(int[] eidxs, int[] deptnos, String[] roles, String[] grades, String[] estatuses) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE emp SET deptno =?, role =?, grade =?, estatus=? WHERE eidx=?";
			ps = conn.prepareStatement(sql);
			int count = 0;
			for (int i = 0; i < eidxs.length; i++) {
				ps.setInt(1, deptnos[i]);
				ps.setString(2, roles[i]);
				ps.setString(3, grades[i]);
				ps.setString(4, estatuses[i]);
				ps.setInt(5, eidxs[i]);
				count += ps.executeUpdate();
			}

			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}

	// 나를 제외한 모든 사원 수 구하기 - 더블 페이징 시 모든 사원 목록
	public int empAllListCnt(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT COUNT(*) FROM emp WHERE id != ? ";
			int count = 0;
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			if (rs.next()) {
				count = rs.getInt(1);
			}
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

	// 검색 결과에 따른 사원 수 구하기
	public int empSearchCnt(String id, String input, String search) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT COUNT(*) " + "FROM(SELECT * FROM emp,dept WHERE emp.deptno = dept.deptno and " + input
					+ " LIKE ? and id != ?) a";
			ps = conn.prepareStatement(sql);
			ps.setString(1, "%" + search + "%");
			ps.setString(2, id);
			rs = ps.executeQuery();
			int count = 0;
			if (rs.next()) {
				count = rs.getInt(1);
			}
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

	public ArrayList<EmployeeDTO> empSearch(String id, String input, String search, int currentPage, int listSize) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			ArrayList<EmployeeDTO> list = new ArrayList<>();
			String sql = "select a.* FROM(SELECT rownum as rnum, dname, name, email, tel, addr, estatus, role, grade, id, eidx FROM emp, dept WHERE emp.deptno=dept.deptno and id != ? and "
					+ input + " like ? order by eidx desc) a" + " where rnum >= ? and rnum <= ?";
			int start = (currentPage - 1) * listSize + 1;
			int end = currentPage * listSize;
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			ps.setString(2, "%" + search + "%");
			ps.setInt(3, start);
			ps.setInt(4, end);
			rs = ps.executeQuery();
			while (rs.next()) {
				String dname = rs.getString("dname");
				String name = rs.getString("name");
				String email = rs.getString("email");
				String tel = rs.getString("tel");
				String addr = rs.getString("addr");
				String estatus = rs.getString("estatus");
				String role = rs.getString("role");
				String grade = rs.getString("grade");
				id = rs.getString("id");
				int eidx = rs.getInt("eidx");
				EmployeeDTO edto = new EmployeeDTO();
				edto.setEidx(eidx);
				edto.setId(id);
				edto.setDname(dname);
				edto.setName(name);
				edto.setEmail(email);
				edto.setTel(tel);
				edto.setAddr(addr);
				edto.setEstatus(estatus);
				edto.setRole(role);
				edto.setGrade(grade);
				list.add(edto);
			}
			return list;
		} catch (Exception e) {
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

	public boolean roleCheck(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT role FROM emp WHERE id=? AND role= '1'";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();

			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
			return false;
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

	public Boolean roleCheck(String id, String pw) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT id, pw FROM emp WHERE id=? and pw=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			ps.setString(2, com.softicecream.security.JavaDataSequrModule.getSHA256(pw));
			rs = ps.executeQuery();
			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	/* 로그인 관련 메서드 */
	public Boolean loginCheck(String id, String pw) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT id,pw FROM emp WHERE id=? and pw=? and estatus='승인'";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			String temp = com.softicecream.security.JavaDataSequrModule.getSHA256(pw);
			ps.setString(2, temp);
			rs = ps.executeQuery();
			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	/* 비밀번호 재설정 step1 관련 메서드 */
	public Boolean ResetPasswordStep1(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT * FROM emp WHERE id=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	/* 비밀번호 재설정 step2 관련 메서드 */
	public int ResetPasswordStep2(String pw, String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE emp SET pw=? WHERE id=?";
			ps = conn.prepareStatement(sql);
			String temp = com.softicecream.security.JavaDataSequrModule.getSHA256(pw);
			ps.setString(1, temp);
			ps.setString(2, id);
			int count = ps.executeUpdate();
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return ERROR;
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	/* 아이디찾기 관련 메서드 */
	public String findId(String name, String tel) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT id FROM emp WHERE name=? and tel=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, name);
			ps.setString(2, tel);
			rs = ps.executeQuery();
			String id = "";
			if (rs.next()) {
				id = rs.getString("id");
			}
			return id;
		} catch (Exception e) {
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
			}
		}
	}

	/* 로그인 시 이름 가져오는 메서드 */
	public EmployeeDTO getName(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT name, dname  FROM emp JOIN dept ON emp.deptno = dept.deptno WHERE id=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			EmployeeDTO edto = new EmployeeDTO();
			if (rs.next()) {
				String username = rs.getString("name");
				String dname = rs.getString("dname");
				edto.setName(username);
				edto.setDname(dname);
			}
			return edto;
		} catch (Exception e) {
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
			}
		}
	}

	   public ArrayList<EmployeeDTO> getEmpName() {
		      try {
		         conn = com.softicecream.db.SoftIceCreamDB.getCon();
		         String sql = "SELECT name,dname, eidx FROM emp,dept where emp.deptno=dept.deptno";
		         ps = conn.prepareStatement(sql);
		         rs = ps.executeQuery();
		         ArrayList<EmployeeDTO> arr = new ArrayList<>();

		         while (rs.next()) {
		            EmployeeDTO dto = new EmployeeDTO(); // 다시 공부하세요
		            String username = rs.getString("name");
		            String dname = rs.getString("dname");
		            int eidx = rs.getInt("eidx");
		            dto.setName(username);
		            dto.setDname(dname);
		            dto.setEidx(eidx);
		            arr.add(dto);
		         }
		         return arr;
		      } catch (Exception e) {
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
		         }
		      }
		   }

	/* 아이디 중복 확인 메서드 */
	public boolean registerIdCheck(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT id FROM emp WHERE id = ?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();

			return rs.next();
		} catch (Exception e) {
			e.printStackTrace();
			return false;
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

	/* 메일 보낼때 이메일 가져와서 비교하기 위한 메서드 */
	public String getReceiverEmail(String email) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT email FROM emp WHERE email=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			rs = ps.executeQuery();
			String receiver = "";
			if (rs.next()) {
				receiver = rs.getString("email");
			}
			return receiver;
		} catch (Exception e) {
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
			}
		}
	}

	/* 메일 보낼 때 사원번호 가져오는 메서드 */
	public int getReceiverEidx(String email) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT eidx FROM emp WHERE email=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			rs = ps.executeQuery();
			int eidx = 0;
			if (rs.next()) {
				eidx = rs.getInt("eidx");
			}
			return eidx;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	// 보낸 사람 edix 가져오는 메서드 or 현재 로그인된 사용자의 eidx 가져오는 메서드
	public int getSenderEidx(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT eidx FROM emp WHERE id=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			int eidx = 0;
			if (rs.next()) {
				eidx = rs.getInt("eidx");
			}
			return eidx;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
			}
		}
	}

	// 주호 추가
	public int updateImg(String myphoto, String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE emp SET myphoto =? WHERE id = ?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, myphoto);
			ps.setString(2, id);
			int count = ps.executeUpdate();
			return count;
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}

	// 주호 추가
	public String getPhoto(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT myphoto FROM emp WHERE id=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			String myphoto = "";
			rs = ps.executeQuery();
			if (rs.next()) {
				myphoto = rs.getString("myphoto");
			}
			return myphoto;
		} catch (Exception e) {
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
			}
		}
	}

	// 회원 개인 정보
	public EmployeeDTO getMyInfo(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT emp.*, dname FROM emp, dept WHERE id = ? and dept.deptno=emp.deptno";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			rs = ps.executeQuery();
			EmployeeDTO info = null;
			if (rs.next()) {
				info = new EmployeeDTO(rs.getInt("eidx"), id, rs.getString("email"), rs.getString("grade"),
						rs.getString("tel"), rs.getString("addr"), rs.getString("role"), rs.getString("dname"),
						rs.getString("myself"));
			}
			return info;
		} catch (Exception e) {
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

	/** 회원 정보 수정 메서드 **/
	public int updateMyInfo(String id, String name, String addr, String tel, String myself) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "UPDATE emp SET name = ?, addr = ?, tel = ?, myself=? WHERE id =?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, name);
			ps.setString(2, addr);
			ps.setString(3, tel);
			ps.setString(4, myself);
			ps.setString(5, id);

			return ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (conn != null)
					conn.close();
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
	}

	// 주호 추가
	public String roleByWrite(String id) {
		try {
			conn = com.softicecream.db.SoftIceCreamDB.getCon();
			String sql = "SELECT role FROM emp WHERE id = ?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, id);
			String role = "";
			rs = ps.executeQuery();
			if (rs.next()) {
				role = rs.getString("role");
			}
			return role;
		} catch (Exception e) {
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

}
