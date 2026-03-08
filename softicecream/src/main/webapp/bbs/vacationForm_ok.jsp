<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<% 
ldao.setAct("휴가신청서요청");
String title=request.getParameter("title");
String type=request.getParameter("type");
String stadate=request.getParameter("stadate");
String enddate=request.getParameter("enddate");
String content=request.getParameter("content");
String id=(String) session.getAttribute("id");

int result=bdao.bbs_Vac_Write(id, title, type, stadate, enddate, content);

if(result>0){
   %>
   <script>
   window.alert('결재가 상신되었습니다.')
   location.href='bbsList.jsp';
   </script>
   <%
}else{
   %>
   <script>
   window.alert('결재상신 실패');
   </script>
   <%
}
%>