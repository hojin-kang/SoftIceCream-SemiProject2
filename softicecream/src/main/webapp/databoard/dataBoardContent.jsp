<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="com.softicecream.databoard.DataBoardReplyDTO"%>
<jsp:useBean id="ddao" class="com.softicecream.databoard.DataBoardReplyDAO" />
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
<link rel="stylesheet" type="text/css" href="/softicecream/css/boardWrite.css">
<%
String bridx_s=request.getParameter("bridx");
int bridx = Integer.parseInt(bridx_s);
DataBoardReplyDTO dbto = ddao.dataBoardReplyContent(bridx);
%>
<script>
function deleteCheck(){
	if(dataBoardDelete == true){
		location.href='dataBoardContentDelete_ok.jsp?bridx=<%=bridx%>';
	}
	else{
		window.alert('자료 삭제가 취소 되었습니다.');
	}
}
</script>
</head>

<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>
	<%String role = !edao.roleByWrite(id).equals("1")?"readonly":""; %>
	<section class="freeBoardWriter">
		<div class="writerCard">

			<h2>자료실 내용</h2>

			<form name="dataBoardContent" action="dataBoardContentUpdate_ok.jsp" enctype="multipart/form-data" method="post">
				<div class="formRow">
					<label>게시판</label> 
						<input type="text" value="자료실" readonly>
						<input type="hidden" name="bridx" value="<%=dbto.getBridx()%>">
				</div>
				<div class="formRow">
					<label>작성자</label> 
					<input type="text" name="writer" value="<%=dbto.getWriter()%>">
				</div>

				<div class="formRow">
					<label>작성일</label> 
					<input type="text" name="writedate" value="<%=dbto.getWritedate()%>" readonly>
				</div>
				<div class="formRow">
					<label>조회수</label> 
					<input type="text" value="<%=dbto.getReadnum()%>" readonly>
				</div>

				<div class="formRow">
					<label>첨부된 파일</label>
					<% String fname = dbto.getFname(); %>
					<% if(fname == null || fname.equals("")) { 
						fname = "첨부된 파일이 없습니다."; 
						} %>
					<% if(!fname.equals("첨부된 파일이 없습니다.")) { %>
					<a href="/softicecream/databoard/data/<%=fname%>" download><%=fname%></a>
					<% } else { %>
					<input type="text" value="<%=fname%>" readonly>
					<% } %>
				</div>
				<div class="formRow">
				<label>파일 첨부</label>
					<%if(edao.roleByWrite(id).equals("1")||edao.roleByWrite(id).equals("2")){ %>
					<input type="file" name="fname" readonly>
					<%} %>
					</div>
				<div class="formRow">
					<label>내용</label>
					<textarea name="content" <%=role%>><%=dbto.getContent()%></textarea>
				</div>

				<div class="submitBox">
					<a href="dataBoard.jsp"> <input type="button" value="목록"></a>
						<%if(edao.roleByWrite(id).equals("1")||edao.roleByWrite(id).equals("2")){ %>
						<input type="submit" value="수정"> 
						<input id="dataBoardDeleteBtn" type="button" value="삭제">
						<%} %>
				</div>
			</form>
		</div>
	</section>
</main>
</div>
<script>
var dataBoardDeleteBtn=document.getElementById('dataBoardDeleteBtn');
var dataBoardDelete=false;
dataBoardDeleteBtn.addEventListener('click', function(){
	dataBoardDelete=window.confirm('자료를 정말 삭제하시겠습니까?');
	deleteCheck();
});

</script>
<%@include file="../footer.jsp"%>
</html>
