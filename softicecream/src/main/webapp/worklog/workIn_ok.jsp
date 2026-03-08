<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="wdto" class="com.softicecream.worklog.WorkLogDTO" scope="session" />
<jsp:useBean id="wdao" class="com.softicecream.worklog.WorkLogDAO" scope="session" />
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("출근");
String id = (String) session.getAttribute("id");
int count=wdao.workIn(id);

String msg = count>0?"출근완료":"출근실패";
%>
<script>
window.alert('<%=msg%>');
location.href="/softicecream/main.jsp";
</script>