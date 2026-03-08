<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="java.sql.*"%>
<%@page import="com.softicecream.notice.*"%>
<%@page import="com.softicecream.calendar.*"%>
<%@page import="com.softicecream.mail.*"%>
<%@page import="com.softicecream.worklog.*" %>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.io.File"%>
<%@page import="java.sql.Date"%>
<jsp:useBean id="dao" class="com.softicecream.calendar.calendarDAO" scope="session"></jsp:useBean>
<jsp:useBean id="ndao" class="com.softicecream.notice.NoticeDAO"></jsp:useBean>
<jsp:useBean id="wdao" class="com.softicecream.worklog.WorkLogDAO"></jsp:useBean>
<jsp:useBean id="mdao" class="com.softicecream.mail.MailDAO"></jsp:useBean>
<jsp:useBean id="chatdao" class="com.softicecream.chat.ChatDAO" scope="session"></jsp:useBean>

<%
request.setCharacterEncoding("utf-8");
String search = request.getParameter("search");
if(search==null){
   search = "%";
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Soft Ice Cream</title>
<meta name="description" content="Semi Project2"/>
<meta name="author" content="JunBeom" />
<link rel="shortcut icon" href="/softicecream/logoImg/softicecreamfavicon-removebg.png" type="image/x-icon" />

<link rel="stylesheet" type="text/css" href="/softicecream/css/mainLayout.css">

<!-- ==================== 추가 스타일 ==================== -->
<style>
   .no-result-wrapper {
      margin: 40px auto;
      padding: 30px 40px;
      width: 70%;
      background: #ffffff;
      border-radius: 16px;
      border: 1px solid #e2e2e2;
      box-shadow: 0 2px 10px rgba(0,0,0,0.08);
      text-align: center;
      font-family: "Pretendard", sans-serif;
   }

   .no-result-title {
      font-size: 1.5rem;
      font-weight: 700;
      color: #333;
      margin-bottom: 15px;
   }

   .no-result-title span {
      color: #d9534f; 
   }

   .no-result-desc {
      font-size: 1rem;
      color: #555;
      margin-bottom: 25px;
   }

   .suggestion-box {
      text-align: left;
      margin: 0 auto;
      display: inline-block;
   }

   .suggestion-box ul {
      padding-left: 20px;
      color: #666;
      line-height: 1.6;
   }

   .suggestion-box li::marker {
      color: #4a90e2; 
      font-size: 1.2rem;
   }


</style>
</head>

<body>

   <%@include file="../header.jsp"%>

   <div class="mainLayout">

      <%@include file="../aside.jsp"%>

      <main>
         <div class="no-result-wrapper">

            <p class="no-result-title">
               "<span><%=search%></span>" 의 검색 결과가 없습니다.
            </p>

            <p class="no-result-desc">
               아래 제안을 참고해 다시 검색해보세요.
            </p>

            <div class="suggestion-box">
               <ul>
                  <li>철자가 정확한지 확인하세요.</li>
                  <li>다른 검색어로 시도해보세요.</li>
                  <li>좀 더 일반적인 검색어를 사용해보세요.</li>
               </ul>
            </div>

         </div>
      </main>
   </div>

   <%@include file="/footer.jsp" %>
   <jsp:include page="chat/chat.jsp"/>

</body>
</html>
