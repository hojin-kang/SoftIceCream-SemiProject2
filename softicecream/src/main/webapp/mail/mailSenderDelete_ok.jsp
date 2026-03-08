<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<jsp:useBean id="mdao" class="com.softicecream.mail.MailDAO"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>

<%
ldao.setAct("보낸메일삭제");
	String delStr = request.getParameter("delete");
	String arr[] = delStr.split(",");
	
	int result = mdao.mailSenderUpdate(arr);
	String msg = result>0?"선택하신 "+result+"개의 메일이 삭제되었습니다.":"메일 삭제 실패";
%>
<script>
	window.alert('<%=msg%>');
	location.href='mailSent.jsp';
</script>