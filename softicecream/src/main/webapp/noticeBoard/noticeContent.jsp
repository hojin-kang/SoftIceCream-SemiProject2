<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.softicecream.notice.*"%>
<jsp:useBean id="cdao" class="com.softicecream.comment.CommentDAO"
	scope="session"></jsp:useBean>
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
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/boardWrite.css">
</head>
<%
String cp_s = request.getParameter("cp");
if (cp_s == null || cp_s.equals("")) {
	cp_s = "1";
}
int cp = Integer.parseInt(cp_s);//현재 페이지
cdao.setCp(cp);

String bridx_s = request.getParameter("bridx");
if (bridx_s == null || bridx_s.equals("")) {
	bridx_s = "0";
}
int bridx = Integer.parseInt(bridx_s);
ndao.noticeReadnumUpdate(bridx);
String cp2 = request.getRequestURI();
cdao.setLink(cp2);
NoticeDTO dto = ndao.noticeContent(bridx);
cdao.setBridx(bridx);
if (dto == null) {
%>
<script>
	window.alert('잘못된 접근 또는 삭제된 게시글 입니다');
	location.href = 'noticeList.jsp';
</script>
<%
return;
}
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

				<h2>본문내용</h2>

				<form name="noticeUpdate" action="noticeUpdate_ok.jsp">
					<div class="formRow">
						<label>게시판</label> <input type="text" name="boardType"
							value="공지게시판" readonly>
					</div>

					<div class="formRow">
						<label>작성자</label> <input type="text" name="writer"
							value="<%=dto.getWriter()%>" readonly>
					</div>

					<div class="formRow">
						<label>작성일</label> <input type="text"
							value="<%=dto.getWritedate()%>" readonly>
					</div>

					<div class="formRow">
						<label>조회수</label> <input type="text" name="readnum"
							value="<%=dto.getReadnum()%>" readonly>
					</div>

					<div class="formRow">
						<label>제목</label> <input type="text" name="title"
							placeholder="제목을 입력해 주세요." value="<%=dto.getTitle()%>">
					</div>
					<div class="formRow">
						<label>내용</label>
						<textarea name="content"><%=dto.getContent()%></textarea>
					</div>

					<div class="formRow">
						<label>첨부된 파일명</label>
						<%
						String fname = dto.getFname();
						if (fname == null || fname.equals("")) {
							fname = "첨부된 파일이 없습니다.";
						}
						%>
						<input type="text" value="<%=fname%>" readonly>
					</div>

					<div class="formRow">
						<label>파일 첨부</label> <input type="file" name="fname">
					</div>
					<div class="submitBox">
						<input type="hidden" name="bridx" value="<%=bridx%>">
						<input type="submit" name="update" value="수정">
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <input
							type="submit" name="update" value="삭제">
					</div>
				</form>
			</div>
			<jsp:include page="../comment/comment.jsp" />
		</section>
	</main>
	</div>
	<%@include file="/footer.jsp"%>
</body>
</html>