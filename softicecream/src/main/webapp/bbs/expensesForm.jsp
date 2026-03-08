<%@page import="com.softicecream.bbs.BbsDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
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
<style>
/* ===== 전체 레이아웃 ===== */
section {
    width: 800px;
    margin: 0 auto;
}

/* ===== 제목 ===== */
h2 {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    margin-bottom: 25px;
    color: #333;
}

/* ===== 문서 카드 ===== */
form article {
    background: #ffffff;
    border: 1px solid #e5e5e5;
    box-shadow: 0 1px 3px rgba(0,0,0,0.05);
    border-radius: 10px;
    padding: 25px;
}

table {
    width: 100%;
    border-collapse: collapse;
    font-size: 14px;
}

/* ===== 테이블 헤더 ===== */
th {
    background-color: #f7f7f7;
    padding: 12px 10px;
    font-size: 14px;
    width: 120px;
    border: 1px solid #e5e5e5;
    text-align: center;
}

/* ===== 테이블 데이터 ===== */
td {
    border: 1px solid #e5e5e5;
    padding: 10px;
    background: #fff;
    font-size: 14px;
}

/* ===== Input 스타일 ===== */
input[type="text"],
textarea {
    width: 100%;
    font-size: 14px;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 6px;
    outline: none;
    box-sizing: border-box;
}

input[type="text"]:focus,
textarea:focus {
    border-color: #4A90E2;
}

/* ===== textarea ===== */
#textcon {
    width: 100%;
    height: 280px;
    resize: none;
    line-height: 1.6;
}

/* ===== 제출 버튼 ===== */
input[type="submit"] {
    padding: 9px 18px;
    background: #4A90E2;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 14px;
    cursor: pointer;
}

input[type="submit"]:hover {
    background: #3b78c3;
}
</style>
<script src="https://kit.fontawesome.com/3f5acacf0e.js"
   crossorigin="anonymous"></script>
<link rel="stylesheet" type="text/css"
   href="/softicecream/css/mainLayout.css">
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
      <h2>지 출 결 의 서</h2>
      <form name="expenses_write" action="expensesForm_ok.jsp">
         <article>
            <table cellspacing="0">
            <%
            String grade="";
            
            BbsDTO dto=bdao.formContent(username);
            
            switch(Integer.parseInt(dto.getGrade())){
              case 1:grade="부장";break;
             case 2:grade="차장";break;
             case 3:grade="과장";break;
             case 4:grade="대리";break;
             case 5:grade="주임";break;
             case 6:grade="신입";break;
              }
            %>
               <tr>
                  <th id="th_1">제목</th>
                  <td colspan="4" id="td_1"><input type="text" size="40px"
                     name="title" value="[<%=dto.getDname() %>/<%=username %>]지출결의서" id="textbox"></td>
               </tr>
               <tr>
                  <th id="th_1">부서</th>
                  <td colspan="4" id="td_1"><%=dto.getDname() %></td>
               </tr>
               <tr>
                  <th id="th_1">성명</th>
                  <td colspan="4" id="td_1"><%=username %></td>
               </tr>
               <tr>
                  <th id="th_1">직급</th>
                  <td colspan="4" id="td_1"><%=grade%></td>
               </tr>
               <tr>
                  <th id="th_1">품목</th>
                  <td colspan="4" id="td_1"><input type="text" name="item" required></td>
               </tr>
               <tr>
                  <th id="th_1">금액</th>
                  <td colspan="4" id="td_1"><input type="text" name="price" required></td>
               </tr>
               <tr>
                  <th id="th_1">비고</th>
                  <td colspan="4" id="td_1"><input type="text" name="content" required></td>
               </tr>
               <tr>
                  <td colspan="5" id="td_1">
                     <textarea name="content" id="textcon" readonly>
상기 금액의 지출을 결재하여 주시기 바랍니다.
                     </textarea>
                  </td>
               </tr>
               <tr>
                  <td colspan="5" align="right"><input type="submit"
                     value="결재상신"></td>
               </tr>
            </table>
         </article>
      </form>
   </section>
</main>
</div>
<%@include file="/footer.jsp" %>
</body>
</html>
