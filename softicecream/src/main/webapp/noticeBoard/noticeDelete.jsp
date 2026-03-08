<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<jsp:useBean id="ndao" class="com.softicecream.notice.NoticeDAO" scope="session"></jsp:useBean>
<%
int bridx=Integer.parseInt(request.getParameter("bridx"));
int count=ndao.noticeDelete(bridx);
String msg=count>0?"삭제완료":"삭제실패";
%>
<script>
   window.alert('<%=msg%>');
   location.href='noticeList.jsp';
</script>