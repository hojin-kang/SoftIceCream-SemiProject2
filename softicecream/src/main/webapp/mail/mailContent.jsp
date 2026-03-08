<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.softicecream.mail.*" %>
<jsp:useBean id="mdao" class="com.softicecream.mail.MailDAO"></jsp:useBean>

<%
    int mailIdx = Integer.parseInt(request.getParameter("mailIdx"));
    MailDTO dto1 = mdao.mailIdxSelect(mailIdx);
    MailDTO dto2 = mdao.mailReceiverSel(mailIdx);
    MailDTO dto3 = mdao.mailSenderSel(mailIdx);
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
<link rel="stylesheet" type="text/css" href="/softicecream/css/mainLayout.css">
<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>

<style>
/* 전체 컨테이너 */
.mailContent {
    width: 1200px;
    margin: 30px auto;
    padding: 30px;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    font-family: "Noto Sans KR", sans-serif;
}

/* 상단 헤더 */
.mailContent__head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}

.mailContent__head h2 {
    font-size: 26px;
    font-weight: 700;
}

.mailContent__head button {
    padding: 8px 16px;
    border: none;
    background: #2f80ed;
    color: white;
    border-radius: 6px;
    font-size: 14px;
    cursor: pointer;
}
.mailContent__head button:hover {
    background: #256ad9;
}

/* 라벨 + input 라인 */
.mailContent__form {
    margin-bottom: 20px;
}

.mailContent__form label {
    display: block;
    font-weight: 600;
    margin-bottom: 6px;
}

.mailContent__form input {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    background: #f9f9f9;
    font-size: 15px;
    color: #333;
}

/* 날짜와 첨부파일 라인 */
.mailInfoLine {
    display: flex;
    justify-content: space-between;
    margin: 15px 0;
    color: #666;
    font-size: 14px;
}

/* 첨부파일 */
.mailAttachment a {
    color: #2f80ed;
    text-decoration: underline;
}
.mailAttachment i {
    margin-right: 5px;
}

/* 메일 본문 */
.mailContent__body {
    margin-top: 20px;
    padding: 20px;
    background: #fafafa;
    border-radius: 8px;
    min-height: 400px;
    line-height: 1.7;
    font-size: 15px;
    white-space: pre-wrap;
}
</style>
</head>

<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>

    <section class="mailContent">

        <!-- 헤더 -->
        <div class="mailContent__head">
            <h2>메일 내용</h2>
            <button onclick="location.href='mail.jsp'">목록으로</button>
        </div>

        <!-- 제목 -->
        <div class="mailContent__form">
            <label>제목</label>
            <input type="text" value="<%=dto1.getMtitle()%>" readonly>
        </div>

        <!-- 보낸사람 -->
        <div class="mailContent__form">
            <label>보낸 사람</label>
            <input type="text" value="<%=dto3.getSenderemail()%>" readonly>
        </div>

        <!-- 받는사람 -->
        <div class="mailContent__form">
            <label>받는 사람</label>
            <input type="text" value="<%=dto2.getReceiveremail()%>" readonly>
        </div>

        <!-- 날짜 + 첨부파일 -->
        <div class="mailInfoLine">
            <div class="mailDate">📅 <%=dto1.getMwritedate()%></div>

            <div class="mailAttachment">
                <% if(dto1.getMfname() != null && !dto1.getMfname().equals("")) { %>
                    <a href="/softicecream/mail/userfolder/<%=dto1.getMfname()%>" download>
                        <i class="fa-solid fa-paperclip"></i><%=dto1.getMfname()%>
                    </a>
                <% } %>
            </div>
        </div>

        <!-- 본문 -->
        <div class="mailContent__body">
            <%=dto1.getMcontent()%>
        </div>

    </section>
</main>
</div>
<%@include file="/footer.jsp" %>
</body>
</html>
