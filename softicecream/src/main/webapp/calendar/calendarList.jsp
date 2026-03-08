<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@page import="java.util.*"%>
<%@page import="java.sql.Date"%>
<%@page import="com.softicecream.calendar.*"%>
<jsp:useBean id="dao" class="com.softicecream.calendar.calendarDAO" scope="session"></jsp:useBean>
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
<link rel="stylesheet" type="text/css"
   href="/softicecream/css/mainLayout.css">
<style>
.clListbody {
    background-color: #f5f5f5;
    font-family: 'Noto Sans KR', sans-serif;
    margin: 0;
    padding: 0;
}

.calcon {
    margin: 60px auto;
    max-width: 1000px;
    padding: 0 20px;
}

.clListTable {
    width: 100%;
    border-collapse: collapse;
    background-color: #ffffff;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.clListTable th {
    background-color: #d6d9e6;
    color: #333;
    font-size: 28px;
    font-weight: 600;
    padding: 18px;
    text-align: center;
    border-bottom: 1px solid #c1c4d6;
}

.clListTable td {
    padding: 15px 12px;
    font-size: 20px;
    color:#333;
    border-bottom: 1px solid #e1e3ea;
    vertical-align: middle;
    background-color: #ffffff;
}


.clListTable input[type="checkbox"] {
    margin-right: 10px;
    transform: scale(1.1);
    cursor: pointer;
}

.clListTable a {
    text-decoration: none;
    color:#333;
    font-weight: 500;
}


/* 삭제 버튼만 시그니처 색상 적용 */
#dddel{
    float:right;
    color:#333;
    border: none;
    padding: 10px 18px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 18px;
    margin-top: 12px;
}

#dddel:hover{
	background-color:#ffffff;
}

</style>


</head>


	<body class="clListbody">
		<!--  Header -->
		<%@include file="../header.jsp"%>

		<div class="mainLayout">
			<!-- Aside -->
			<%@include file="../aside.jsp"%>
					<!-- Main -->
			<main>
   <section class="calcon">
      <article>
      <div>
      <form name="cdelete" action="calendarDelete.jsp">
         <table class="clListTable">
         
            <tr>
            <th colspan="2">일정 더보기</th>
            </tr>
            <tr>
            <th  align="right"><input type="submit" value="삭제" id="dddel"></th>
            </tr>
            
            <%
            String cdate=request.getParameter("sdate");
            Date sdate=Date.valueOf(cdate);
         int count=dao.calendarCount(sdate,id);
         
            ArrayList<calendarDTO> arr=dao.calendarList(id,sdate);
            if(arr==null||arr.size()==0){
               %>
               <tr>
               <td colspan="2">일정이 없습니다</td>
               </tr>
               <%
            }else{
               for(int i=0;i<arr.size();i++){
               calendarDTO dto=arr.get(i);
               %>
               
               <tr>
                  <td colspan="2"><input type="checkbox" name="del" value="<%=dto.getCidx()%>"><a href="#" onclick="window.open('calendarContent.jsp?cidx=<%=dto.getCidx()%>','task','width=500 height=500')"><%=dto.getCtitle() %></a></td>
               </tr>
               <%
               }
            }
         %>   
   
         </table>         
      </form>
      </div>
      </article>
   </section>
</main>
</div>
<%@include file="/footer.jsp" %>
</body>
</html>