<%@page import="java.util.Calendar"%>
<%@page import="java.time.LocalDate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%@page import="com.softicecream.worklog.*" %>
<jsp:useBean id="wdao" class="com.softicecream.worklog.WorkLogDAO"/>
<!DOCTYPE html>
<html>
<style>
/* ===================== 공통 영역 ===================== */
.workLog__section {
    margin: 0 auto;
    text-align: center;
    padding-top: 10px;
}

/* ===================== 타이틀 ===================== */
.workLog__title {
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 25px;
    color: #0B1F3A; 
}

/* ===================== 월 이동 ===================== */
.workLog__monthNav {
    font-size: 22px;
    font-weight: 600;
    margin-bottom: 25px;
    color: #0B1F3A;
}

.workLog__monthNav a {
    text-decoration: none;
    color: #0B1F3A;
    margin: 0 18px;
    font-weight: 700;
    transition: 0.2s;
}

.workLog__monthNav a:hover {
    color: #1F3D6C; 
}

/* ===================== 테이블 영역 ===================== */
.workLog__tableBox {
    width: 1000px;      
    margin: 0 auto;
}

/* ===================== 테이블 ===================== */
.workLog__table {
    width: 100%;
    border-collapse: collapse;
    border-radius: 10px;
    overflow: hidden;     
    background: #ffffff;
    border: 1px solid #d1d9e6;
    box-shadow: 0px 3px 8px rgba(0,0,0,0.08); 
    table-layout: fixed;
}

/* 헤더 */
.workLog__table th {
    background-color: #0B1F3A; 
    color: #ffffff;             
    font-size: 16px;
    padding: 13px 0;
    letter-spacing: 0.5px;
}

/* 셀 */
.workLog__table td {
    background-color: #ffffff;
    font-size: 15px;
    padding: 12px 0;
    border-bottom: 1px solid #e6e9ef;
    color: #333;
}

/* 호버 시 라인 강조 */
.workLog__table tr:hover td {
    background-color: #f4f6fb; 
}

/* 기록 없음 */
.workLog__empty {
    font-size: 15px;
    color: #666;
    padding: 22px 0;
}

.arrowLogo{
   width:30px;
   height:30px;
}
</style>
<link rel="stylesheet" href="../css/mainLayout.css" type="text/css">
<head>
<%
String name = (String) session.getAttribute("userName"); 
LocalDate ld =  LocalDate.now();
int year=0;
int month=0;
if((request.getParameter("month")==null&&request.getParameter("year")==null)||(request.getParameter("year").equals("")&&request.getParameter("month").equals(""))){
   month = ld.getMonthValue();
   year = ld.getYear();
}
else if(request.getParameter("month")!=null&&request.getParameter("year")!=null){
   month=Integer.parseInt(request.getParameter("month"));
   year=Integer.parseInt(request.getParameter("year"));
}
if(month <= 0){
   month = 12;
   year = year-1;
}else if(month > 12){
   month = 1;
   year = year+1;
}
%>
<meta charset="UTF-8">
<title><%=name %>님의 출/퇴 현황</title>
<link rel="stylesheet" href="/softicecream/css/mainLayout.css" type="text/css">
<script src="https://kit.fontawesome.com/3f5acacf0e.js"
   crossorigin="anonymous"></script>
</head>
	<body>
		<!--  Header -->
		<%@include file="../header.jsp"%>

		<div class="mainLayout">
			<!-- Aside -->
			<%@include file="../aside.jsp"%>
					<!-- Main -->
			<main>
<section class="workLog__section">
<div>
<h1 class="workLog__title">근무기록</h1>
</div>
<div>
<h2 class="workLog__monthNav"><a href="workList.jsp?month=<%=month-1%>&year=<%=year%>"><img src="/softicecream/logoImg/arrow-left.png" class="arrowLogo"></a><%=year%>-<%=month %><a href="workList.jsp?month=<%=month+1%>&year=<%=year%>"><img src="/softicecream/logoImg/arrow-right.png" class="arrowLogo"></a></h2>
</div>
<div class="workLog__tableBox">
<table class="workLog__table">
<tr>
<th>출근 시간</th>
<th>퇴근 시간</th>
</tr>
<%
ArrayList<WorkLogDTO> result = wdao.yearByMonthWorkTimeList(id, year, month);
if(result.size()!=0){
for(WorkLogDTO wdto:result){%>
   <tr>
   <td>
      <%
      if(wdto.getIntime()==null || wdto.getIntime().equals("")){
         %>
            기록 없음
         <%
      }else{
         %>
         <%=wdto.getIntime() %>
         <%
      }
      %>
   </td>
   <td>
      <%
      if(wdto.getOuttime()==null || wdto.getOuttime().equals("")){
         %>
            기록 없음
         <%
      }else{
         %>
         <%=wdto.getOuttime() %>
         <%
      }
      %>
   </td>
   </tr>
   <%}
}else{%>
   <tr>
   <td colspan="2">기록이 존재하지 않습니다.</td>
   </tr>
<%}%>
</table>
</div>
</section>
</main>
</div>
<%@include file="../footer.jsp"%>
</body>
</html>