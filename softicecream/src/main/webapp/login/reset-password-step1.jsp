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
<link rel="stylesheet" type="text/css" href="/softicecream/css/reset-pwd-step1.css">
<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>
</head>
<body>
<main>
    <div class="container">
        <form name="fm" action="reset-password-step1_ok.jsp">
            <div class="container__div">
                <h1>Soft Ice Cream</h1>
                <h4>비밀번호를 찾고자하는 아이디를 입력해주세요.</h4>
            </div>

            <div class="container__div" id="id_logo_container">
				<div class="input-box">
				    <i class="fa-solid fa-user"></i>
				    <input type="text" name="id" placeholder="아이디">
				</div>
                <input type="submit" value="다음" id="nextBtn">
            </div>

            <div class="footerBtns">
                <span>아이디가 기억나지 않는다면?</span>&nbsp;&nbsp;&nbsp;
                <span><a href="findId.jsp">아이디 찾기</a></span>
            </div>
        </form>
    </div>
</main>
</body>
</html>
