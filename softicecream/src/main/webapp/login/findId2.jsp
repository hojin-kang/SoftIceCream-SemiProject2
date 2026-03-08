<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Soft Ice Cream</title>
<link rel="stylesheet" type="text/css" href="/softicecream/css/findId2.css">
</head>
<%
	String id = (String)session.getAttribute("id");
	if(id == null || id.equals("")){
		id="";
	}
%>
<body>
<main>
	<section>
		<div class="container">
			<h1>아이디 찾기</h1>
			<h4>사원님의 정보와 일치하는 아이디입니다.</h4>
			<div class="main-div">
				<fieldset>
					<ul>
						<li><%=id %></li>
					</ul>
				</fieldset>
			</div>
			<div class="footBtns">
				<form name="fm" action="login.jsp">
					<input type="submit" value="로그인하기">
				</form>
				<form name="fm" action="reset-password-step1.jsp">
					<input type="submit" value="비밀번호 찾기">
				</form>
			</div>
			<h4>Soft Ice Cream</h4>
		</div>
	</section>
</main>
</body>
<%
	session.invalidate();
%>
</html>