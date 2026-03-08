<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.softicecream.comment.*"%>
<jsp:useBean id="cdao" class="com.softicecream.comment.CommentDAO"
	scope="session"></jsp:useBean>
<%
int totalCon = cdao.commentCount(cdao.getBridx());//총 게시글
int listSize = 5;//게시글 수
int pageSize = 5;//페이지 수
int cp = cdao.getCp();

/**총 페이지*/
int totalPage = totalCon / listSize + 1;
if (totalCon % listSize == 0)
	totalPage--;

/**현재 페이지 그룹*/
int userGroup = cp / pageSize;
if (cp % pageSize == 0)
	userGroup--;

String writer = (String) session.getAttribute("id");
%>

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
<body>
	<main>
		<section>
			<h3>
				댓글&nbsp;<%
			int count = cdao.commentCount(cdao.getBridx());
			%><%=count%></h3>

			<article class="viewall">
				<%
				ArrayList<CommentDTO> arr = cdao.commentList(cp, listSize, cdao.getBridx());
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
							String id = (String) session.getAttribute("id");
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
				if (arr.size() != 0) {
				%>
				<div class="page">
					<%
					if (userGroup != 0) {
					%>
					<a
						href="/softicecream/noticeBoard/noticeContent.jsp?bridx=<%=cdao.getBridx()%>&cp=<%=(userGroup - 1) * pageSize + pageSize%>">&lt;&lt;</a>
					<%
					}
					for (int i = userGroup * pageSize + 1; i <= userGroup * pageSize + pageSize; i++) {
					%>
					&nbsp;&nbsp;<a
						href="/softicecream/noticeBoard/noticeContent.jsp?bridx=<%=cdao.getBridx()%>&cp=<%=i%>"><%=i%></a>&nbsp;&nbsp;
					<%
					if (i == totalPage) {
						break;
					}
					}
					if (userGroup != (totalPage / pageSize) - (totalPage % pageSize == 0 ? 1 : 0)) {
					%>
					<a
						href="/softicecream/noticeBoard/noticeContent.jsp?bridx=<%=cdao.getBridx()%>&cp=<%=(userGroup + 1) * pageSize + 1%>">&gt;&gt;</a>
					<%
					}
					%>
				</div>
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
							<input type="submit" value="등록">
						</div>
					</form>
				</div>

			</article>
		</section>
	</main>
</body>
</html>
