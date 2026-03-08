<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.softicecream.freeboard.*"%>

<jsp:useBean id="bdto" class="com.softicecream.freeboard.FreeBoardDTO"></jsp:useBean>
<jsp:useBean id="bdao" class="com.softicecream.freeboard.FreeBoardDAO"></jsp:useBean>

<%
String searchContent = request.getParameter("search");
if (searchContent == null || searchContent.equals("")) {
	searchContent = "";
}

String so = request.getParameter("searchOption");
if (so == null || so.equals("")) {
	so = "";
}

//======================================================================//
// 1. 사용자의 현재 위치 받아와서 시작은 첫페이지로 세팅해주기
String cp_s = request.getParameter("page");
if (cp_s == null || cp_s.equals("")) {
	cp_s = "1";
}
int cp = Integer.parseInt(cp_s);

int bnum = 1;

// 2. DB에서 총 데이터 값 받아오기
int totalCnt = bdao.getTotalCnt(bnum, so, searchContent);

// 3. 한 페이지에 보여줄 리스트 수, 페이지 수 고정시키기
int listSize = 0;
String ls_s = request.getParameter("listSize");
if (ls_s == null || ls_s.equals("")) {
	ls_s = "10";
}
listSize = Integer.parseInt(ls_s);
String status1 = "";
String status2 = "";
String status3 = "";
if (listSize == 5) {
	status1 = "selected";
} else if (listSize == 10) {
	status2 = "selected";
} else if (listSize == 15) {
	status3 = "selected";
}

int pageSize = 5;

// 4. 페이지 시작값과 마지막값 공식화 시키기
int userGroup = cp / 5;
if (cp % pageSize == 0) {
	userGroup--;
}
int startPage = (userGroup * pageSize) + 1;
int endPage = startPage + pageSize;

// 5. 총 데이터를 pageSize로 나눴을 때 총 몇개의 페이지가 필요한지 공식화 하기
int totalPage = (totalCnt / listSize) + 1;
if (totalCnt % listSize == 0) {
	totalPage--;
}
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
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/mainLayout.css">
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/board.css">
</head>
<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>
			<section class="receivedMail">
				<div class="receivedMail__header">
					<div class="receivedMail__title">자유게시판</div>

					<div class="rightGroup">
						<div class="receivedMail__actions">
							<select name="ListCount"
								onchange="location.href='/softicecream/freeBoard/freeBoard.jsp?listSize='+this.value">
								<option <%=status1%> value="5">5개씩</option>
								<option <%=status2%> value="10">10개씩</option>
								<option <%=status3%> value="15">15개씩</option>
							</select>
							<button type="button"
								onclick="location.href='/softicecream/freeBoard/freeBoardWriter.jsp'">글쓰기</button>
						</div>
					</div>
				</div>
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
						<tbody>
							<%
							ArrayList<FreeBoardDTO> arr = bdao.boardList(bnum, cp, listSize, so, searchContent);
							if (arr == null || arr.size() == 0) {
							%>
							<tr>
								<td colspan="4">등록된 게시글이 없습니다.</td>
							</tr>
							<%
							}
							for (int i = 0; i < arr.size(); i++) {
							%>
							<tr>
								<td><%=arr.get(i).getBridx()%></td>
								<td><a
									href="freeBoardContent.jsp?bridx=<%=arr.get(i).getBridx()%>&readnum=<%=arr.get(i).getReadnum()%>"><%=arr.get(i).getTitle()%></a></td>
								<td><%=arr.get(i).getWriter()%></td>
								<td><%=arr.get(i).getWritedate()%></td>
								<td><%=arr.get(i).getReadnum()%></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>
					<div class="mailFooter">
						<div class="Paging">
							<%
							if (startPage != 1) {
							%>
							<a
								href="/softicecream/freeBoard/freeBoard.jsp?page=<%=startPage - 1%>&listSize=<%=listSize%>">
								◀ </a>
							<%
							}
							%>
							<%
							for (int i = startPage; i < endPage; i++) {
								if (i > totalPage) {
									break;
								}
							%>
							<a
								href="/softicecream/freeBoard/freeBoard.jsp?page=<%=i%>&listSize=<%=listSize%>"><%=i%></a>
							<%
							}
							%>
							<%
							if (totalPage > endPage) {
							%>
							<a
								href="/softicecream/freeBoard/freeBoard.jsp?page=<%=startPage + pageSize%>&listSize=<%=listSize%>">
								▶ </a>
							<%
							}
							%>
							<br>
							<form action="freeBoard.jsp">
								<div class="searchWrapper">
									<select name="searchOption">
										<option value="title">제목</option>
										<option value="writer">작성자</option>
									</select> <input type="text" name="search" class="inputBox"
										placeholder="검색어를 입력해주세요"> <input type="submit"
										class="searchButton" name="searchBtn" value="검색">
								</div>
							</form>
						</div>
					</div>
				</article>
			</section>
		</main>
		</div>
		<%@include file="/footer.jsp" %>
</body>
</html>