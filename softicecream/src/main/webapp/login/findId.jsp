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
<link rel="stylesheet" type="text/css" href="/softicecream/css/findId.css">
<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>
</head>
<body>
<main>
    <div class="container">
        <h1>아이디 찾기</h1>
        <h4>이름과 휴대전화번호를 입력해주세요.</h4>
        <form name="fm" action="findId_ok.jsp" method="post">

            <div class="input-box">
                <i class="fa-solid fa-circle-user"></i>
                <input type="text" name="name" placeholder="이름을 입력해주세요." required>
            </div>

            <div class="input-box">
                <i class="fa-solid fa-phone"></i>
                <input type="text" name="tel" placeholder="휴대전화번호를 입력해주세요." required>
            </div>

            <input type="submit" value="다음" id="nextBtn">

        </form>
    </div>
</main>
</body>
</html>
