<%@page import="com.softicecream.bbs.BbsDTO"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>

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

<link rel="stylesheet" type="text/css" href="/softicecream/css/mainLayout.css">

<style>
/* ---------------- 전체 컨테이너 ---------------- */
body {
    margin: 0;
    padding: 0;
    color: #333;
    font-family: "Noto Sans KR", "Apple SD Gothic Neo", sans-serif;
}

main {
    display: flex;
}

/* 중앙 게시판 영역 고정 너비로 통일 */
.freeBoard {
	background: #fff;
	border-radius:10px;
    width: 1000px;
    margin: 0 auto;
    padding:10px;
}

/* 페이지 타이틀 */
.freeBoard .page-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 14px;
}

.freeBoard h2 {
    margin: 0;
    font-size: 22px;
    font-weight: 700;
    color: #222;
}


/* ---------------- 테이블 스타일 ---------------- */
.table-card {
    width: 100%;
    border-radius: 8px;
    overflow: hidden;
    border: 1px solid #e9e9e9;
    box-shadow: 0 1px 3px rgba(0,0,0,0.02);
    background: #fff;
}

.table-card table {
    width: 100%;
    border-collapse: collapse;
}

.table-card thead th {
    background: #fafafa;
    padding: 14px 12px;
    font-size: 14px;
    border-bottom: 1px solid #ececec;
    text-align: center;
    font-weight: 700;
    color: #333;
}

.table-card thead tr:first-child th {
    text-align: center;
    font-size: 15px;
    padding: 12px;
}

.table-card tbody td {
    padding: 12px;
    font-size: 14px;
    color: #444;
    border-bottom: 1px solid #f1f1f1;
    vertical-align: middle;
}

/* 번호, 작성자, 날짜, 결재상태 셀 정렬 */
.table-card tbody td:nth-child(1),
.table-card tbody td:nth-child(3),
.table-card tbody td:nth-child(4),
.table-card tbody td:nth-child(5) {
    text-align: center;
    white-space: nowrap;
}

/* 제목 셀은 왼쪽 정렬 */
.title-cell {
    text-align: left;
    padding-left: 12px;
}

/* row hover */
.table-card tbody tr:hover {
    background: #fbfcfd;
}

/* 링크 스타일 (제목 링크) */
.table-card a {
    color: #2b6fb6;
    text-decoration: none;
}

.table-card a:hover {
    text-decoration: underline;
}

/* ---------------- 배지 (공지 등) ---------------- */
.notice-badge {
    display: inline-block;
    min-width: 46px;
    padding: 3px 6px;
    background: #e23d3d;
    color: #fff;
    font-weight: 700;
    font-size: 12px;
    text-align: center;
    border-radius: 4px;
    margin-right: 10px;
    vertical-align: middle;
    flex-shrink: 0;
}

/* ---------------- 페이지네이션 ---------------- */
.footDiv {
    padding: 18px 0;
    text-align: center;
    background: #fff;
}

.footDiv a {
    display: inline-block;
    margin: 0 6px;
    padding: 6px 10px;
    border-radius: 6px;
    color: #555;
    text-decoration: none;
    border: 1px solid transparent;
}

.footDiv a:hover {
    background: #f3f6fb;
    color: #222;
}
/* 목록-결재상태 영역 */
.wait-text {
    color: #ff3b30; /* 밝은 빨간색 */
    font-weight: bold;
}
</style>

<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>
</head>

<%
int totalCnt = bdao.getTotalCnt_Pay((String)session.getAttribute("id"));
int listSize = 5;
int pageSize = 5;

String cp_s = request.getParameter("cp");
if (cp_s == null || cp_s.equals("")) {
	cp_s = "1";
}
int cp = Integer.parseInt(cp_s);

int totalPage = totalCnt / listSize + 1;
if (totalCnt % listSize == 0)
	totalPage--;

int userGroup = cp / pageSize;
if (cp % pageSize == 0)
	userGroup--;
%>

<body>
	<%@include file="/header.jsp"%>
	<main>
		<%@include file="/aside.jsp"%>

		<section class="freeBoard">
			<div class="page-header">
				<h2>결재 승인 게시판</h2>
			</div>

			<!-- 테이블 카드 -->
			<article class="table-card">
				<table>
					<thead>
						<tr>
							<th colspan="5">결재 문서 목록</th>
						</tr>
						<tr>
							<th style="width:80px;">번호</th>
							<th style="width:400px;">제목</th>
							<th>요청자</th>
							<th>작성일</th>
							<th>결재상태</th>
						</tr>
					</thead>

					<tbody>
						<%
						ArrayList<BbsDTO> arr = bdao.payList(id, cp, listSize);
						if (arr == null || arr.size() == 0) {
						%>
						<tr>
							<td colspan="5" align="center">현재 요청된 결재 문서가 없습니다.</td>
						</tr>
						<%
						} else {
							for (int i = 0; i < arr.size(); i++) {
						%>
						<tr>
							<td><%=arr.get(i).getBridx()%></td>
							<td class="title-cell">
								<%
									switch (arr.get(i).getRnum()) {
									case 1:
								%>
									<a href="/softicecream/bbs/vacationForm_read.jsp?bridx=<%=arr.get(i).getBridx()%>&rnum=<%=arr.get(i).getRnum()%>"><%=arr.get(i).getTitle()%></a>
								<%
										break;
									case 2:
								%>
									<a href="/softicecream/bbs/draftProposalForm_read.jsp?bridx=<%=arr.get(i).getBridx()%>&rnum=<%=arr.get(i).getRnum()%>"><%=arr.get(i).getTitle()%></a>
								<%
										break;
									case 3:
								%>
									<a href="/softicecream/bbs/expensesForm_read.jsp?bridx=<%=arr.get(i).getBridx()%>&rnum=<%=arr.get(i).getRnum()%>"><%=arr.get(i).getTitle()%></a>
								<%
										break;
									}
								%>
							</td>
							<td><%=arr.get(i).getName()%></td>
							<td><%=arr.get(i).getWritedate()%></td>
							<td><%if(arr.get(i).getPstatus().equals("대기")){
								%><span class="wait-text"><%=arr.get(i).getPstatus()%></span><%
							}else{%>
							<%=arr.get(i).getPstatus()%>
							<%} %>
							</td>
						</tr>
						<%
							}
						}
						%>
					</tbody>
				</table>
			</article>

			<!-- 페이지네이션 -->
			<div class="footDiv">
				<%
				if (userGroup != 0) {
				%>
				<a href="payList.jsp?cp=<%=(userGroup - 1) * pageSize + pageSize%>">&lt;&lt;</a>
				<%
				}
				%>
				<%
				for (int i = userGroup * pageSize + 1; i <= userGroup * pageSize + pageSize; i++) {
					if (i > totalPage) {
						break;
					}
				%>
				<a href="payList.jsp?cp=<%=i%>"><%=i%></a>
				<%
				}
				%>
				<%
				if (userGroup != (totalPage / pageSize) - (totalPage % pageSize == 0 ? 1 : 0)) {
				%>
				<a href="payList.jsp?cp=<%=(userGroup + 1) * pageSize + 1%>">&gt;&gt;</a>
				<%
				}
				%>
			</div>

		</section>
	</main>
	<%@include file="/footer.jsp" %>
</body>
</html>
