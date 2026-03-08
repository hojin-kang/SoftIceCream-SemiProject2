<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="wdto" class="com.softicecream.worklog.WorkLogDTO" scope="session" />
<jsp:useBean id="wdao" class="com.softicecream.worklog.WorkLogDAO" scope="session" />
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("퇴근");
ldao.insertlog();
String id = (String) session.getAttribute("id");
int result=wdao.workOut(id);
String msg = result>0?"퇴근완료":"퇴근실패";
%>
<script>
window.alert('<%=msg%>');
location.href='/softicecream/login/login.jsp';
</script>