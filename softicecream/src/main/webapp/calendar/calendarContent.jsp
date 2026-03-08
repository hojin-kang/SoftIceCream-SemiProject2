<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@page import="com.softicecream.calendar.*" %>
 <%@page import="java.sql.*" %>
 <jsp:useBean id="dao" class="com.softicecream.calendar.calendarDAO" scope="session"></jsp:useBean>
<!DOCTYPE html>
<%
   String cidx_s=request.getParameter("cidx");
      
   if(cidx_s==null||cidx_s.equals("")){
      cidx_s="0";
   }
   int cidx=Integer.parseInt(cidx_s);
   calendarDTO dto=dao.calendarContent(cidx);
   if(dto==null){
      %>
      <script>
         window.alert('삭제되거나 존재하지 않는 일정입니다');
         location.href='calendar.jsp?cdate='+'<%=dao.getCp()%>';
      </script>
      <%
      return;
   }
%>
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
</head>
<style>
body {
    font-family: 'Arial', sans-serif;
    background-color: #f5f5f5;
    margin: 0;
    padding: 0;
}

/* 전체 테이블 = 카드처럼 만들기 */
table{
    margin: 60px auto;
    width: 450px;
    border-collapse: collapse;
    background: #ffffff;
    padding: 0;
    border-radius: 14px;
    box-shadow: 0 6px 22px rgba(0,0,0,0.12);
    overflow: hidden;
}

/* 각 줄 공통 */
th, td{
    padding: 18px 20px;
    font-size: 16px;
    color:#333;
}

/* 상단 제목/날짜 라인 */
th{
    background: #fafafa;
    border-bottom: 1px solid #eee;
    font-weight: 600;
}

/* 제목, 날짜 input */
#text1, #text2{
    width: 70%;
    height: 40px;
    padding: 0 12px;
    font-size: 15px;
    border-radius: 6px;
    border: 1px solid #ccc;
    outline: none;
    background: #fff;
    transition: 0.25s ease;
}

#text1:focus, #text2:focus{
    border-color: #7abaff;
    box-shadow: 0 0 5px rgba(122,186,255,0.45);
}

/* textarea = 카드 스타일 */
#con_con textarea{
    width: 90%;
    height: 230px;
    padding: 14px;
    font-size: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    outline: none;
    resize: none;
    background: #fff;
    transition: 0.25s ease;
}

#con_con textarea:focus{
    border-color: #7abaff;
    box-shadow: 0 0 5px rgba(122,186,255,0.45);
}

/* 닫기 버튼 */
td a span{
    display:inline-block;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 6px;
    border: 1px solid #bbb;
    background:#fafafa;
    cursor:pointer;
    transition: 0.2s ease;
}

td a span:hover{
    background:#e6e6e6;
}

/* 링크 색 고정 */
a:link, a:visited{
    color:#444;
    text-decoration:none;
}
a:hover{
    color:#222;
}

/* textarea 있는 row */
#con_con td{
    background: #ffffff;
    padding-top: 25px;
    padding-bottom: 25px;
}

</style>
<body>
<main>
   <table>   
   <tr id="con_top" valign="top">
      <th>제목: <input type="text" name="ctitle" value="<%=dto.getCtitle()%>" readonly id="text1"></th>
      </tr>
      <tr>
      <th>날짜:<input type="text" name="cdate" value="<%=dto.getCdate()%>" readonly id="text2"></th>
      </tr>
      
   <tr id="con_con" valign="middle">
      <td colspan="2" align="center"><textarea cols="55" name="content" ><%=dto.getBcontent()%></textarea></td>
   </tr>   
   </table>

</main>
</body>

</html>