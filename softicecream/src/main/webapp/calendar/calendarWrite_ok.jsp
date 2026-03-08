<%@page import="java.sql.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="dto" class="com.softicecream.calendar.calendarDTO"></jsp:useBean>
<jsp:setProperty property="*" name="dto"/>
<jsp:useBean id="dao" class="com.softicecream.calendar.calendarDAO" scope="session"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("캘린더업로드");
String cdate_s=request.getParameter("date");
Date cdate=Date.valueOf(cdate_s);
String id = (String)session.getAttribute("id");
if(dto.getCtitle()==null||dto.getBcontent()==null){
   %>
   <script>
   window.alert('제목 또는 내용을 입력하세요');
   location.href='calendarWrite.jsp?cdate=<%=cdate%>';
   </script>
   <%
   return;
}
%>
<jsp:setProperty property="cdate" name="dto" value="<%=cdate %>"/>
<%
int count=dao.calendarAdd(dto,id);
String msg=count>0?"등록성공":"등록실패";
%>
<script>
   window.alert('<%=msg%>');
   opener.location.reload();
   window.self.close();
</script>