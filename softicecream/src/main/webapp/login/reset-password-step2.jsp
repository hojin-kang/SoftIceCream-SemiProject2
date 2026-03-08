<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
<link rel="stylesheet" type="text/css" href="/softicecream/css/reset-pwd-step2.css">
<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>
</head>
<%
	String id = (String)session.getAttribute("step1Id");
%>
<body>
<main>
    <div class="container">
        <form name="fm" action="reset-password-step2_ok.jsp" method="post">
            <input type="hidden" name="id" value="<%=id%>">

            <h1>Reset Password</h1>
            <h4>새로운 비밀번호를 입력해주세요.</h4>

            <div class="input-box">
                <i class="fa-solid fa-lock"></i>
                <input type="password" name="newPw" placeholder="새 비밀번호" required>
            </div>

            <div class="input-box">
                <i class="fa-solid fa-lock"></i>
                <input type="password" name="newPwCheck" placeholder="새 비밀번호 확인" required>
            </div>

            <input type="submit" value="확인" id="submitBtn">
        </form>
    </div>
</main>
</body>
</html>
