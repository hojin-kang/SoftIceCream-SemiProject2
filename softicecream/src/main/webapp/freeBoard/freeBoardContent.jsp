<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.oreilly.servlet.*"%>
<%@page import="com.softicecream.emp.EmployeeDTO"%>
<%@page import="com.softicecream.comment.*"%>
<jsp:useBean id="bdto" class="com.softicecream.freeboard.FreeBoardDTO"></jsp:useBean>
<jsp:useBean id="bdao" class="com.softicecream.freeboard.FreeBoardDAO"></jsp:useBean>
<jsp:useBean id="cdao" class="com.softicecream.comment.CommentDAO"
	scope="session"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<!-- SEO -->
	<title>Soft Ice Cream</title>
	<meta name="description" content="Semi Project2" />
	<meta name="author" content="JunBeom" />
	<link rel="shortcut icon"
		href="/softicecream/logoImg/softicecreamfavicon-removebg.png"
		type="image/x-icon" />
	
	<!-- OG (Open Graph Data)-->
	<meta property="og:title" content="준범의 포트폴리오" />
	<meta property="og:type" content="website" />
	<meta property="og:image"
		content="/softicecream/logoImg/softicecreamfavicon-removebg.png" />
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/mainLayout.css">
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/boardWrite.css">
<style>
/* ================= 댓글 카드 ================= */
.viewall, .commentwrite {
	width: 800px;
	margin: 15px auto 0;
	padding: 12px 18px;
	border: 1px solid #ddd;
	border-radius: 10px;
	background-color: #fafafa;
	box-sizing: border-box;
}

/* 댓글 하나 */
.view {
	border-bottom: 1px solid #eee;
	padding: 6px 0;
	font-size: 14px;
}

/* 댓글 헤더 + 내용 flex */
.head-content {
	display: flex;
	align-items: flex-start;
	gap: 10px;
	flex-wrap: wrap;
}

.writer {
	font-weight: bold;
	font-size: 14px;
}

.content {
	flex: 1;
	font-size: 14px;
	white-space: pre-wrap;
	word-break: break-word;
}

.up_del {
	font-size: 12px;
	color: #888;
}

.up_del a {
	color: #888;
	text-decoration: none;
	margin-left: 6px;
}

.up_del a:hover {
	color: #555;
}

/* 댓글 날짜 */
.date {
	font-size: 12px;
	color: #aaa;
	margin-top: 2px;
}

/* 답글 작성 */
.recomment details {
	margin-top: 4px;
	border: 1px solid #ccc;
	border-radius: 6px;
	padding: 6px 10px;
	width: fit-content;
	font-size: 13px;
}

.recomment summary {
	cursor: pointer;
	font-weight: bold;
}

.recomment textarea {
	width: 600px;
	height: 50px;
	margin-top: 4px;
	padding: 5px;
	font-size: 13px;
	border: 1px solid #ccc;
	border-radius: 6px;
	resize: none;
}

.recomment input[type="submit"] {
	margin-top: 4px;
	padding: 4px 10px;
	background-color: #4A90E2;
	color: #fff;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 13px;
}

.recomment input[type="submit"]:hover {
	background-color: #357ABD;
}

/* 댓글 입력폼 */
.commentwrite textarea {
	width: 600px;
	height: 60px;
	padding: 6px;
	font-size: 14px;
	border-radius: 6px;
	border: 1px solid #ccc;
	resize: none;
}

.commentwrite input[type="submit"] {
	width: 70px;
	height: 30px;
	font-size: 13px;
	background-color: #4A90E2;
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
}

.commentwrite input[type="submit"]:hover {
	background-color: #357ABD;
}

/* 페이징 */
.page {
	text-align: center;
	margin-top: 8px;
	font-size: 13px;
}

.page a {
	text-decoration: none;
	color: #4A90E2;
	margin: 0 4px;
}

.page a:hover {
	text-decoration: underline;
}
</style>
</head>
<%
String bridx_s = request.getParameter("bridx");
if (bridx_s == null || bridx_s.equals("")) {
	bridx_s = "0";
}
int bridx = Integer.parseInt(bridx_s);

int readnum = Integer.parseInt(request.getParameter("readnum"));
readnum++;
bdao.readNum(readnum, bridx);

cdao.setBridx(bridx);
bdto = bdao.selTitleList(bridx);
String writer = (String) session.getAttribute("id");
String cp2 = request.getRequestURI();
cdao.setLink(cp2);
%>
<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>
			<section class="freeBoardWriter">
				<div class="writerCard">
					<h2>게시글내용</h2>

					<form name="updateForm" action="freeBoardContent_ok.jsp">


						<div class="formRow">
							<label>게시판</label> <input type="text" name="boardType"
								value="자유게시판" readonly>
						</div>

						<div class="formRow">
							<label>작성자</label> <input type="text" name="writer"
								value="<%=bdto.getWriter()%>">
						</div>

						<div class="formRow">
							<label>작성일</label> <input type="text" name="writedate"
								value="<%=bdto.getWritedate()%>" readonly>
						</div>

						<div class="formRow">
							<label>조회수</label> <input type="text" name="readnum"
								value="<%=bdto.getReadnum()%> " readonly>
						</div>

						<div class="formRow">
							<label>제목</label> <input type="text" name="title"
								placeholder="제목을 입력해 주세요." value="<%=bdto.getTitle()%>">
						</div>

						<div class="formRow">
							<label>내용</label>
							<textarea name="content"><%=bdto.getContent()%></textarea>
						</div>
						<div class="formRow">
							<label>첨부된 파일명</label>
							<%
							String fname = bdto.getFname();
							if (fname == null || fname.equals("")) {
								fname = "첨부된 파일이 없습니다.";
							}
							%>
							<input type="text" name="fname" value="<%=fname%>" readonly>
						</div>
						<div class="formRow">
							<label>파일 첨부</label> <input type="file" name="fileUpload">
						</div>
						<div class="submitBox">
							<input type="hidden" name="idx" value="<%=bridx_s%>"> <input
								type="submit" name="update" value="수정">
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <input
								type="submit" name="update" value="삭제">
						</div>
					</form>
				</div>
				<%
				// 1. 총 댓글 수 | 보여줄 게시글 수 | 보여줄 페이지 수
				int totalComment = cdao.commentCount(bridx);
				int listSize = 5;
				int pageSize = 5;
				// 2. 현재 사용자 위치
				String cp_s = request.getParameter("page");
				if (cp_s == null || cp_s.equals("")) {
					cp_s = "1";
				}
				int cp = Integer.parseInt(cp_s);
				// 3. 위치 그룹화
				int userGroup = cp / pageSize;
				if (cp % pageSize == 0) {
					userGroup--;
				}
				// 4. 페이지 그룹화
				int totalPage = totalComment / listSize + 1;
				if (totalComment % listSize == 0) {
					totalPage--;
				}
				// 5. 시작값 / 마지막 값
				int startPage = (userGroup * 5) + 1;
				int endPage = (startPage + listSize) - 1;
				%>
				<h3>
					댓글&nbsp;
					<%=totalComment%>
				</h3>
				<article class="viewall">
					<%
					ArrayList<CommentDTO> arr = cdao.commentList(cp, listSize, bridx);
					if (arr == null || arr.size() == 0) {
					%>
					<div>아직 등록된 댓글이 없습니다</div>
					<%
					} else {
					for (int i = 0; i < arr.size(); i++) {
						CommentDTO dto = arr.get(i);
					%>
					<div class="view">
						<form name="recomm"
							action="/softicecream/comment/commentReWrite_ok.jsp">
							<input type="hidden" name="bridx" value="<%=cdao.getBridx()%>">
							<input type="hidden" name="writer" value="<%=writer%>"> <input
								type="hidden" name="ref" value="<%=dto.getRef()%>"> <input
								type="hidden" name="lev" value="<%=dto.getLev()%>"> <input
								type="hidden" name="step" value="<%=dto.getStep()%>">

							<div class="head-content">
								<%
								for (int z = 0; z < dto.getLev(); z++) {
									out.print("&nbsp;&nbsp;");
								}
								%>
								<%
								if (dto.getLev() != 0) {
								%><span class="l">L</span>
								<%
								}
								%>
								<span class="writer"><%=dto.getWriter()%></span> <span
									class="content"><%=dto.getContent()%></span>
								<%
								String userid = (String) session.getAttribute("id");
								if (id.equals(dto.getWriter())) {
								%>
								<span class="up_del"><a
									href="/softicecream/comment/commentDelete.jsp?commidx=<%=dto.getCommidx()%>">삭제</a></span>
								<%
								}
								%>
							</div>

							<div class="date"><%=dto.getWritedate()%></div>

							<div class="recomment">
								<details>
									<summary>댓글</summary>
									<textarea name="content" placeholder="댓글을 입력해주세요"></textarea>
									<input type="submit" value="등록">
									<input type="hidden" name="readnum" value="<%=readnum%>">
								</details>
							</div>
						</form>
					</div>
					<%
					}
					}
					%>
				</article>
				<article>
					<%
					if (userGroup != 0) {
					%>
					<a
						href="freeBoardContent.jsp?page=<%=startPage - 1%>&bridx=<%=cdao.getBridx()%>&readnum=<%=readnum%>">◀</a>
					<%
					}
					for (int i = startPage; i <= endPage; i++) {
					if (i > totalPage) {
						break;
					}
					%>
					<a
						href="freeBoardContent.jsp?page=<%=i%>&bridx=<%=cdao.getBridx()%>&readnum=<%=readnum%>"><%=i%></a>
					<%
					}
					if (endPage < totalPage) {
					%>
					<a
						href="freeBoardContent.jsp?page=<%=endPage + 1%>&bridx=<%=cdao.getBridx()%>&readnum=<%=readnum%>">▶</a>
					<%
					}
					%>
					<div class="commentwrite">
						<form name="comment"
							action="/softicecream/comment/commentWrite_ok.jsp">
							<input type="hidden" name="bridx" value="<%=cdao.getBridx()%>">
							<input type="hidden" name="writer" value="<%=writer%>">
							<div class="botton2">
								<textarea name="content" placeholder="댓글을 입력해주세요"></textarea>
								<input type="hidden" name="readnum" value="<%=readnum%>">
								<input type="submit" value="등록">
							</div>
						</form>
					</div>
				</article>
			</section>
		</main>
		</div>
		<%@include file="/footer.jsp"%>
</body>
</html>