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

<link rel="stylesheet" type="text/css" href="/softicecream/css/login.css">
<script src="https://kit.fontawesome.com/3f5acacf0e.js" crossorigin="anonymous"></script>
</head>
<%
	String msg = "";
	Cookie cks [] = request.getCookies();
	if(cks!=null){
		for(int i=0; i<cks.length; i++){
			if(cks[i].getName().equals("rememberId")){
				msg = cks[i].getValue();
			}
		}
	}
%>
<body>
<main>
	<div class="container">
		<div class="left-pannel">
			<div class="profile">
				<img src="/softicecream/logoImg/SoftIceCreamLogo.png" alt="회사로고" id="profile-img">
				<h3>Soft Ice Cream</h3>
				<p id="social-text">Semi Project 2</p>
			</div>
		</div>
		<div class="right-pannel">
			<h2>Sign In</h2>
			<form name="login-form" action="login_ok.jsp">
				<div class="input-box">
					<i class="fa-solid fa-user"></i>
					<input type="text" name="id" value="<%=msg %>" placeholder="ID를 입력해주세요."><br>
				</div>
				<div class="input-box">
					<i class="fa-solid fa-lock"></i>
					<input type="password" name="pw" placeholder="PW를 입력해주세요."><br>
				</div>
				<input type="submit" value="CONTINUE" id="btnCTN"><br>
				<div class="login-footer-row">
				    <label class="remember-id">
				        <input type="checkbox" name="rememberId" <%=!msg.equals("")?"checked":"" %>  value="1"> Remember ID
				    </label>
				    <a href="/softicecream/login/reset-password-step1.jsp" class="forgot-link">Forgot your password?</a>
				</div>
				<p class="footer" id="createacc"><a href="/softicecream/login/account.jsp">Create Your Account</a></p>
			</form>
		</div>
	</div>
</main>
</body>
</html>