<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	
	<title><%=session.getAttribute("userName")%>님의 사원 정보 수정</title>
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
<link rel="stylesheet" href="/softicecream/css/mainLayout.css"
   type="text/css">
<style>

section {
    margin: 0 auto;
    display: flex;
    justify-content: center;
}

/* 메인 form */
form {
    background: #ffffff;
    width: 100%;
    max-width: 550px; 
    padding: 25px 30px; 
    margin-top: 25px; 
    border-radius: 10px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.1);
    text-align: center;
}

/* 제목 */
form h1 {
    font-size: 20px; 
    font-weight: 700;
    color: #333;
    margin-bottom: 20px; 
}

/* 프로필 영역 */
.myPageupdate {
    display: flex;
    flex-direction: column;
    gap: 14px; 
    align-items: center;
}

/* 프로필 사진 */
.myPageupdate img {
    width: 90px; 
    height: 90px; 
    border-radius: 50%;
    object-fit: cover;
    background: #ddd;
    box-shadow: 0 2px 6px rgba(0,0,0,0.25);
}

/* 프로필 사진 수정 버튼 */
#updatePhoto {
    padding: 6px 10px; 
    background: #3f8cff;
    color: white;
    border-radius: 6px;
    font-size: 13px; 
    border: none;
    cursor: pointer;
    transition: 0.2s;
}

#updatePhoto:hover {
    background: #1d6eff;
}

/* 정보 영역 하나로 묶음 */
.myInfo {
    width: 100%;
    background: #fafafa;
    padding: 15px; 
    border-radius: 8px;
    box-shadow: inset 0 0 4px rgba(0,0,0,0.04);
}

/* 정보 row */
.myInfo > div {
    margin-bottom: 12px; 
    text-align: left;
}

/* label 영역 */
.myInfo label,
.myInfo a {
    font-size: 13px;
    font-weight: 600;
    color: #333;
    display: block;
}

/* input 공통 */
.myInfo input[type="text"] {
    width: 85%; 
    padding: 6px 8px; 
    border: 1px solid #ccc;
    border-radius: 5px;
    margin-top: 5px;
    font-size: 13px; 
    height: 28px; 
}

.myInfo input[type="text"]:focus {
    border-color: #3f8cff;
    background: #eef4ff;
    outline: none;
}

/* textarea */
textarea {
    width: 90%; 
    height: 130px; 
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 13px;
    resize: none; 
}

textarea:focus {
    border-color: #3f8cff;
    background: #eef4ff;
    outline: none;
}

/* 버튼들 */
button[type="submit"],
button[type="reset"] {
    padding: 10px 20px; 
    border-radius: 6px;
    border: none;
    font-size: 14px; 
    font-weight: 600;
    cursor: pointer;
    transition: 0.2s;
    width: 50%; 
    margin-top: 8px;
    margin:10px;
}

/* 수정 */
button[type="submit"] {
    background: #4caf50;
    color: white;
}

button[type="submit"]:hover {
    background: #3ea744;
}

/* 취소 */
button[type="reset"] {
    background: #e74c3c;
    color: white;
}

button[type="reset"]:hover {
    background: #d9362e;
}
.edit-buttons{
	display: flex;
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
      <section>
         <form name="infoUpdate" action="myPageUpdate_ok.jsp">
            <h1 style=><%=session.getAttribute("userName")%>님의 사원 정보 수정
            </h1>
            <div class="myPageupdate">
               <img src="/softicecream/images/<%=edao.getPhoto((String)session.getAttribute("id"))%>"
                  alt="myphoto">
               <button id="updatePhoto" type="button">프로필 사진 수정</button>
               <div class="myInfo">
                  <div id="name">
                     <label>이름 <input type="text" name="name"
                        value="<%=session.getAttribute("userName")%>">
                     </label>
                  </div>
                  <div id="addr">
                     <label>주소 <input type="text" name="addr"
                        value="<%=edao.getMyInfo(id).getAddr()%>"
                        size="<%=edao.getMyInfo(id).getAddr().length() + 10%>"></label>
                  </div>
                  <div id="tel">
                     <a href="#">번호 <input type="text" name="tel"
                        value="<%=edao.getMyInfo(id).getTel()%>"></a>
                  </div>
                  <div id="dept">
                     <a href="#">부서 <input type="text" name="dept"
                        value="<%=edao.getMyInfo(id).getDname()%>" disabled></a>
                  </div>
                  <div id="grade">
                     <a href="#"> 직위 <% String role = "";
                     if(edao.getMyInfo(id).getRole()!=null){
                     switch (edao.getMyInfo(id).getRole()) {
                        case "1" :
                           role = "관리자";
                           break;
                        case "2" :
                           role = "팀장";
                           break;
                        case "3" :
                           role = "팀원";
                           break;
                     }}
                     %> <input type="text" name="role" value="<%=role%>" disabled>
                     </a>
                  </div>
                  <div id="grade">
                     <a href="#"> 직급 <%
                     String grade = "";
                     if(edao.getMyInfo(id).getGrade()!=null){
                     switch (edao.getMyInfo(id).getGrade()) {
                        case "1" :
                           grade = "부장";
                           break;
                        case "2" :
                           grade = "차장";
                           break;
                        case "3" :
                           grade = " 과장";
                           break;
                        case "4" :
                           grade = "대리";
                           break;
                        case "5" :
                           grade = "주임";
                           break;
                        case "6" :
                           grade = "신입";
                           break;
                     }
                     }
                     %> <input type="text" name="dept" value="<%=grade%>" disabled>
                     </a>
                  </div>
                  <div id="myself">
                     <label>자기소개
                     </label>
                  </div>
                  <%if(edao.getMyInfo(id).getMyself()==null){%>
                  <textarea name="myself" cols="60" rows="17" placeholder="자기 소개를 작성해주세요"></textarea>                  
                  <%}else{%>
                  <textarea name="myself" cols="60" rows="17"><%=edao.getMyInfo(id).getMyself()%></textarea>   
                  <%}%>
               </div>
               <div class="edit-buttons">
               		<button type="submit">수정</button>
               		<button type="reset">취소</button>
               </div>
            </div>
         </form>

      </section>
   </main>
   </div>
   <%@include file="../footer.jsp"%>
</body>
<script>
   document.getElementById('updatePhoto').addEventListener(
         'click',
         function() {
            window.open('uploadImg.jsp?myPhoto=<%=edao.getPhoto(id)%>', 'uploadImg', 'width=500, height=500, top=300, left=300')
})


</script>
</html>
