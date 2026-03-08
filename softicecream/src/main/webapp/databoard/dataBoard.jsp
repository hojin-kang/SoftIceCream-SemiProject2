<%@page import="com.softicecream.databoard.DataBoardReplyDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%request.setCharacterEncoding("utf-8"); %>
<jsp:useBean id="ddto" class="com.softicecream.databoard.DataBoardReplyDTO"></jsp:useBean>
<jsp:useBean id="ddao" class="com.softicecream.databoard.DataBoardReplyDAO"></jsp:useBean>

<%
// 1. 사용자의 현재 위치 받아와서 시작은 첫페이지로 세팅해주기
String cp_s = request.getParameter("page");
if (cp_s == null || cp_s.equals("")) {
	cp_s = "1";
}
int cp = Integer.parseInt(cp_s);

int bnum = 3;

// 3. 한 페이지에 보여줄 리스트 수, 페이지 수 고정시키기
String listSize_s=request.getParameter("ListCount");
if(listSize_s==null || listSize_s.equals("")){
	listSize_s="10";
}
int listSize = Integer.parseInt(listSize_s);
int pageSize = 5;

// 4. 페이지 시작값과 마지막값 공식화 시키기
int userGroup = cp / 5;
if (cp % pageSize == 0) {
	userGroup--;
}
int startPage = (userGroup * pageSize) + 1;
int endPage = startPage + pageSize;
String search= request.getParameter("searchOption");
if(search ==null){
	search="";
}
String input = request.getParameter("input");
if(input == null || input.equals("")){
	input = "title";
}
// 2. DB에서 총 데이터 값 받아오기
int totalCnt = ddao.dataBoardCnt(bnum, input, search);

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
			<form name="boardListForm" action="/softicecream/databoard/dataBoardWrite.jsp" method="post">
			<div class="receivedMail__header">
				<div class="receivedMail__title">자료실 게시판</div>
				
				<div class="rightGroup">
					<div class="receivedMail__actions">
						<select class="ListCount" name="ListCount">
							<option value="5" <%=listSize==5?"selected":"" %>>5개씩</option>
							<option value="10"<%=listSize==10?"selected":"" %>>10개씩</option>
							<option value="15" <%=listSize==15?"selected":"" %>>15개씩</option>
						</select>
						<%String role=edao.roleByWrite(id);
						if(role.equals("1")||role.equals("2")){ %>
						<input type="submit" value="글쓰기">
						<% }%>
					</div>
				</div>
			</div>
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
							ArrayList<DataBoardReplyDTO> arr = ddao.dataBoardList(cp, listSize, 3, input, search);
							if (arr == null || arr.size() == 0) {
							%>
							<tr>
								<td colspan="4">등록된 게시글이 없습니다.</td>
							</tr>
							<%
							}else{
							for (int i = 0; i < arr.size(); i++) {
							%>
							<tr>
								<td><%=arr.get(i).getBridx()%></td>
								<td><a
									href="dataBoardContent.jsp?bridx=<%=arr.get(i).getBridx()%>&readnum=<%=arr.get(i).getReadnum()%>"><%=arr.get(i).getTitle()%></a></td>
								<td><%=arr.get(i).getWriter()%></td>
								<td><%=arr.get(i).getWritedate()%></td>
								<td><%=arr.get(i).getReadnum()%></td>
							</tr>
							<%
							}
							}
							%>
						</tbody>
					</table>
					</form>
					<div class="mailFooter">
						<div class="Paging">
							<%
							if (startPage != 1) {
							%>
							<a href="/softicecream/databoard/dataBoard.jsp?page=<%=startPage - 1%>&input=<%=input%>&searchOption=<%=search%>&ListCount=<%=listSize%>">◀
							</a>
							<%
							}
							%>
							<%
							for (int i = startPage; i < endPage; i++) {
								if (i > totalPage) {
									break;
								}
							%>
							<a href="/softicecream/databoard/dataBoard.jsp?page=<%=i%>&input=<%=input%>&searchOption=<%=search%>&ListCount=<%=listSize%>"><%=i%></a>
							<%
							}
							%>
							<%
							if (totalPage > endPage) {
							%>
							<a href="/softicecream/databoard/dataBoard.jsp?page=<%=startPage + pageSize%>&input=<%=input%>&searchOption=<%=search%>&ListCount=<%=listSize%>">▶
							</a>
							<%
							}
							%>
							<br>
						</div>
						<div class="searchWrapper">
						<form name="ddd" action="dataBoard.jsp" method="post">
							<select name="input">
								<option value="title">제목</option>
								<option value="writer">작성자</option>
							</select>
							<input type="text" id="searchName" name="searchOption" placeholder="검색어를 입력해주세요">
							<button type="submit" id="searchButton" class="searchButton">검색</button>
						</form>
						</div>
					</div>
			
		</section>
	</main>
	</div>
	<script>
		document.getElementById('searchButton').addEventListener('click', function() {
					location.href = 'dataBoard.jsp?input=<%=input%>&search=<%=search%>';
		});
		document.boardListForm.ListCount.addEventListener('change', function(){
			location.href = 'dataBoard.jsp?input=<%=input%>&search=<%=search%>&ListCount=' + document.boardListForm.ListCount.value;
		})
	</script>
	<%@include file="/footer.jsp"%>
</body>
</html>