<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.softicecream.notice.*"%>
<%@ page import="java.util.*"%>
<jsp:useBean id="ndao" class="com.softicecream.notice.NoticeDAO"
	scope="session"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	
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
<script src="https://kit.fontawesome.com/3f5acacf0e.js"
	crossorigin="anonymous"></script>
<style>
/* 공지사항 영역 */
.notice-text {
	color: #ff3b30; 
	font-weight: bold;
}
</style>
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/board.css">
</head>
<%
/*검색관련*/
String user = request.getParameter("user");
if (user == null || user.equals(""))
	user = "no";
String key = request.getParameter("key");
if (key == null || key.equals(""))
	key = "";
String option = request.getParameter("option");
if (option == null || option.equals(""))
	option = "";

int bnum = 2;
int totalCon = ndao.noticetotal(bnum, option, key);//총 게시글
int listSize = 5;//게시글 수
int pageSize = 5;//페이지 수

String cp_s = request.getParameter("cp");
if (cp_s == null || cp_s.equals("")) {
	cp_s = "1";
}
int cp = Integer.parseInt(cp_s);//현재 페이지

/**총 페이지*/
int totalPage = totalCon / listSize + 1;
if (totalCon % listSize == 0)
	totalPage--;

/**현재 페이지 그룹*/
int userGroup = cp / pageSize;
if (cp % pageSize == 0)
	userGroup--;
%>
<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>
			<section class="receivedMail">
				<form name="gang" action="noticeWrite.jsp">
					<div class="receivedMail__header">
						<div class="receivedMail__title">공지사항 게시판</div>

						<div class="rightGroup">
							<div class="receivedMail__actions">
								<button type="button"
									onclick="location.href='/softicecream/noticeBoard/noticeWrite.jsp'">글쓰기</button>
							</div>
						</div>
					</div>
				</form>
				<article>
					<table>
						<thead>
							<tr>
								<th>번호</th>
								<th id="title">제목</th>
								<th>작성자</th>
								<th>작성일</th>
								<th>조회수</th>
							</tr>
						</thead>
						<%
						if (user.equals("no")) {
						%>
						<tbody>
							<%
							ArrayList<NoticeDTO> arr = ndao.noticeList(cp, listSize, bnum);
							if (arr == null || arr.size() == 0) {
							%>
							<tr>
								<td>등록된 공지사항이 없습니다</td>
							</tr>
							<%
							} else {
							for (int i = 0; i < arr.size(); i++) {
								NoticeDTO dto = arr.get(i);
							%>
							<tr>
								<td><%=dto.getBridx()%> <span class="notice-text">[공지]</span>
								</td>
								<td><a href="noticeContent.jsp?bridx=<%=dto.getBridx()%>"><%=dto.getTitle()%></a>
								</td>
								<td><%=dto.getWriter()%></td>
								<td><%=dto.getWritedate()%></td>
								<td><%=dto.getReadnum()%></td>
							</tr>
							<%
							}
							}
							%>
						</tbody>
						<%
						} else {
						%>
						<tbody>
							<%
							ArrayList<NoticeDTO> arr = ndao.serch(cp, listSize, bnum, key, option);
							if (arr == null || arr.size() == 0) {
							%>
							<tr>
								<td>검색 결과가 없습니다</td>
							</tr>
							<%
							} else {
							for (int i = 0; i < arr.size(); i++) {
								NoticeDTO dto = arr.get(i);
							%>
							<tr>
								<td><%=dto.getBridx()%> <span class="notice-text">[공지]</span>
								</td>
								<td><a href="noticeContent.jsp?bridx=<%=dto.getBridx()%>"><%=dto.getTitle()%></a>
								</td>
								<td><%=dto.getWriter()%></td>
								<td><%=dto.getWritedate()%></td>
								<td><%=dto.getReadnum()%></td>
							</tr>
							<%
							}
							}
							%>
						</tbody>
						<%
						}
						%>
					</table>
					<div class="mailFooter">
						<div class="Paging">
							<%
							if (userGroup != 0) {
							%>
							<a
								href="noticeList.jsp?cp=<%=(userGroup - 1) * pageSize + pageSize%>&key=<%=key%>&option=<%=option%>&user=<%=user%>">이전
								<i class="fa-solid fa-circle-left"></i>
							</a>
							<%
							}
							%>
							<%
							for (int i = userGroup * pageSize + 1; i <= userGroup * pageSize + pageSize; i++) {
							%>
							&nbsp;&nbsp;<a
								href="noticeList.jsp?cp=<%=i%>&key=<%=key%>&option=<%=option%>&user=<%=user%>"><%=i%></a>&nbsp;&nbsp;
							<%
							if (i == totalPage) {
								break;
							}
							}
							%>

							<%
							if (userGroup != (totalPage / pageSize) - (totalPage % pageSize == 0 ? 1 : 0)) {
							%>
							<a
								href="noticeList.jsp?cp=<%=(userGroup + 1) * pageSize + 1%>&key=<%=key%>&option=<%=option%>&user=<%=user%>">다음
								<i class="fa-solid fa-circle-right"></i>
							</a>
							<%
							}
							%>
							<div class="searchWrapper">
								<form name="serch" action="noticeList.jsp">
									<select name="option">
										<option>제목</option>
										<option>작성자</option>
									</select> <input type="text" name="key" class="inputBox"
										placeholder="검색어를 입력해주세요"> <input type="hidden"
										name="user" value="yes"> <input type="submit"
										class="searchButton" value="검색">
								</form>
							</div>
						</div>
					</div>
				</article>

			</section>
		</main>
	</div>
	<%@include file="/footer.jsp"%>
</body>
</html>