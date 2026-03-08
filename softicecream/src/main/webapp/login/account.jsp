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
<link rel="stylesheet" type="text/css" href="/softicecream/css/account.css">
</head>
<body>
<main>
    <div class="container">
        <h1>회원가입</h1>
        <hr>
        <form name="register" method="post" action="account_ok.jsp" onsubmit="return formCheck()">

            <!-- 이름 -->
            <div class="input-box">
                <input type="text" name="name" placeholder="이름" value="<%=request.getParameter("name") != null ? request.getParameter("name") : ""%>">
            </div>

            <!-- 아이디 + 중복확인 -->
            <div class="input-box">
                <input type="text" name="id" placeholder="아이디" value="<%=request.getParameter("id") != null ? request.getParameter("id") : ""%>">
                <button type="button" id="idCheckBtn">중복확인</button>
            </div>

            <!-- 이메일 자동 생성 -->
            <div class="input-box">
            	<input type="hidden" id="email" name="email" value="<%=request.getParameter("id") != null ? request.getParameter("id")+"@softicecream.com" : ""%>">
                <input type="text" id="email" name="email" value="<%=request.getParameter("id") != null ? request.getParameter("id")+"@softicecream.com" : ""%>"
                	   placeholder="아이디 중복 확인 후 자동 생성" disabled>
               	<small style="color:#555; font-size:12px; display:block; margin-top:3px;">
        			아이디 중복 확인을 누르면 이메일이 자동으로 생성됩니다.
    			</small>
            </div>

            <!-- 비밀번호 -->
            <div class="input-box">
                <input type="password" name="pw" placeholder="비밀번호">
            </div>

            <!-- 비밀번호 확인 + 버튼 -->
            <div class="input-box">
                <input type="password" name="pwCheck" placeholder="비밀번호 확인">
                <button type="button" id="pwdCheckBtn">확인</button>
            </div>

            <!-- 전화번호 -->
            <div class="input-box">
                <input type="text" name="tel" placeholder="전화번호">
            </div>

            <!-- 주소 -->
            <div class="input-box">
                <input type="text" name="addr" placeholder="주소">
            </div>

            <!-- 버튼 -->
            <div class="submit-group">
                <input type="submit" value="회원가입">
                <input type="reset" value="다시작성">
            </div>
        </form>
    </div>
</main>
<script>
<%if(request.getParameter("id")==null){%>
document.getElementById('idCheckBtn').addEventListener('click', function(){
   if(document.register.id.value == null || document.register.id.value==""){
      alert('id를 입력해주세요');
      location.href='account.jsp';
   }else if(document.register.id.value != null || document.register.id.value!="")
   location.href='accountIdCheck.jsp?id='+document.register.id.value+'&name='+document.register.name.value;
});
<%}%>

let pwdCheck=false;

   
document.getElementById('pwdCheckBtn').addEventListener('click', function(){
   if(document.register.pw.value==null || document.register.pw.value=="" ){
        window.alert('비밀번호를 입력해주세요');
        pwdCheck=false;
   }
   else if(document.register.pw.value===document.register.pwCheck.value){
        window.alert('비밀번호가 일치합니다.');
        pwdCheck=true;
     }
   else{
        window.alert('비밀번호가 일치하지 않습니다.');
        document.register.pw.value="";
        document.register.pwCheck.value="";
        pwdCheck=false;
    }
});
function formCheck(){
   if(document.register.name.value==null||document.register.name.value==""){
       window.alert('이름을 입력해주세요');
         return false;
   }
   if(document.register.tel.value==null||document.register.tel.value==""){
       window.alert('전화번호를 입력해주세요');
         return false;
   }
   if(document.getElementById('email').value==null||document.getElementById('email').value==""){
      window.alert('비밀번호 체크 또는 아이디 체크 진행');
      return false;
   }
   if(!pwdCheck){     
        window.alert('비밀번호 체크 또는 아이디 체크 진행');
        return false;
   }
     return true;
  }
</script>
</body>
</html>
