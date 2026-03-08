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
<style>
body{
background: #ff000020;

}
.myPageupdate img {
	margin: 0px auto;
	display: flex;
	align-items: center;
	white-space: nowrap;
	width: 300px;
	height: 300px;
	border-radius: 20%;
	background: #888;
	padding: 1px;
}
form{
	text-align: center;

}
div{
	margin: 20px;
}

</style>
</head>
<body>
<form name="uploadImg" action="uploadImg_ok.jsp" method="post" enctype="multipart/form-data" onsubmit="return checkName()">
<div class="myPageupdate">
<img src="/softicecream/images/<%=request.getParameter("myPhoto")%>"alt="myphoto">
</div>
<input type="file" name="upload" accept=".png, .jpg">
<input type="submit" value="이미지 업로드">
</form>
</body>
<script>
function checkName(){
	const fileIdentifier = document.uploadImg.upload.value;
	if((fileIdentifier.substring(fileIdentifier.lastIndexOf(".png")) == ".png") || (fileIdentifier.substring(fileIdentifier.lastIndexOf(".jpg")) == ".jpg")){
		return true;
	}
	if((fileIdentifier.substring(fileIdentifier.lastIndexOf(".png")) != ".png") || (fileIdentifier.substring(fileIdentifier.lastIndexOf(".jpg")) != ".jpg")){
		window.alert('.png 또는 .jpg 형식이 아니면 이미지 파일을 업로드 할 수 없습니다.'); 
		return false;
	}

}

</script>
</html>