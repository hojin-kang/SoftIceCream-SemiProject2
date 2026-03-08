<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.oreilly.servlet.*"%>
<%@page import="com.softicecream.emp.EmployeeDTO"%>
<jsp:useBean id="ddto" class="com.softicecream.databoard.DataBoardReplyDTO"></jsp:useBean>
<jsp:useBean id="ddao" class="com.softicecream.databoard.DataBoardReplyDAO"></jsp:useBean>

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

<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>
</head>

<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>

    <!-- ★ 통일된 글쓰기 레이아웃 -->
    <section class="freeBoardWriter">
		<div class="writerCard">

            <h2>자료실 글쓰기</h2>

	        <!-- ★ form은 h2 바로 아래 (통일 규칙) -->
	        <form name="writerForm" action="dataBoardWrite_ok.jsp" method="post" enctype="multipart/form-data">
	
	            <div class="writerBox">
	
	                <div class="formRow">
	                    <label>게시판 선택</label>
	                    <select name="boardSelect" onchange="boardChange()">
	                        <option value="1">자유 게시판</option>
	                        <option value="2">공지사항 게시판</option>
	                        <option value="3" selected>자료실 게시판</option>
	                        <option value="4">결재요청 게시판</option>
	                    </select>
	                </div>
	
	                <div class="formRow">
	                    <label>작성자</label>
	                           <input type="text" name="writer" value="<%=username %>" readonly>
	                </div>
	
	                <div class="formRow">
	                    <label>제목</label>
	                    <input type="text" name="title" placeholder="제목을 입력해 주세요.">
	                </div>
	
	                <div class="formRow">
	                    <label>내용</label>
	                    <textarea name="content"></textarea>
	                </div>
	
	                <div class="formRow">
	                    <label>파일 첨부</label>
	                    <input type="file" name="fname">
	                </div>
	
	                <div class="submitBox">
	                    <input type="submit" value="등록">
	                </div>
	
	            </div>
	        </form>
		</div>
    </section>
</main>
</div>
<%@include file="/footer.jsp"%>

</body>

<script>
function boardChange() {
    var value = document.writerForm.boardSelect.value;
    if (value == "1") {
        location.href = '/softicecream/freeBoard/freeBoardWriter.jsp';
    } else if (value == "2") {
        location.href = '/softicecream/noticeBoard/noticeWrite.jsp';
    } else if (value == "3") {
        location.href = '/softicecream/databoard/dataBoardWrite.jsp';
    } else if (value == "4") {
		location.href = '/softicecream/bbs/bbsList.jsp';
	}
}
</script>

</html>
