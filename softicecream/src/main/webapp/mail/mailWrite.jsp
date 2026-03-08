<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
<style>
/* 전체 박스 */
.mailWrite {
	width: 100%;
	max-width: 900px;
	margin: 0 auto;
	font-family: "Noto Sans KR", sans-serif;
	margin-top: 6%;
}

/* 제목 */
.mailWrite h2 {
	font-size: 26px;
	font-weight: 700;
	margin-bottom: 25px;
}

/* 폼 전체 감싸는 카드 스타일 */
.mailWrite__Box {
	width: 800px;
	border: 1px solid #ddd;
	border-radius: 10px;
	padding: 25px;
	background: #fafafa;
}

/* 라벨 + input 한 줄 */
.mailWrite__form {
	margin-bottom: 18px;
	display: flex;
	align-items: center;
}

/* 라벨 */
.mailWrite__form label {
	width: 120px;
	font-size: 15px;
	font-weight: 600;
	color: #444;
	text-align: right;
	margin-right: 15px;
}

/* input, select 공통 */
.mailWrite__form input[type=text], .mailWrite__form textarea {
	padding: 10px 12px;
	font-size: 15px;
	border: 1px solid #ccc;
	border-radius: 6px;
	width: 500px;
	outline: none;
	background: #fff;
}

/* textarea */
textarea {
	height: 300px;
	resize: none;
}

/* 파일 업로드 */
.mailWrite__form input[type=file] {
	width: auto;
}

/* 등록 버튼 */
.submitBox {
	text-align: center;
	margin-top: 25px;
}

.submitBox input[type=submit] {
	padding: 10px 25px;
	background-color: #2f3a56;
	color: #fff;
	font-size: 16px;
	font-weight: bold;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	transition: 0.2s;
}

.submitBox input[type=submit]:hover {
	background: #242d44; 
}

#fa {
	height: 100px;
	resize: none;
}
</style>
</head>
<%
String filename = request.getParameter("filename");
if (filename == null || filename.equals("")) {
	filename = "파일 선택후 추가버튼을 눌러주세요!";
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
			<section class="mailWrite">
				<form name="mail" action="mailWrite_ok.jsp" method="post"
					enctype="multipart/form-data">
					<div class="mailWrite__Box">
						<div class="mailWrite__head">
							<h2>메일 쓰기</h2>
						</div>
						<div class="mailWrite__form">
							<label>받는사람</label> <input type="text" name="receiverName"
								placeholder="이메일 형식으로 작성하세요.">
						</div>
						<div class="mailWrite__form">
							<label>제목</label> <input type="text" name="mtitle">
						</div>
						<div class="mailWrite__form">
							<label>내용</label>
							<textarea name="mcontent"></textarea>
						</div>
						<div class="mailWrite__form">
							<label>파일첨부</label> <input type="file" name="mfname">
						</div>
						<div class="submitBox">
							<input type="submit" value="보내기">
						</div>
					</div>
				</form>
			</section>
		</main>
	</div>
	<%@include file="/footer.jsp"%>
</body>
</html>