<%@page import="java.io.File"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="ddao" class="com.softicecream.databoard.DataBoardReplyDAO" />
<%
String bridx_s=request.getParameter("bridx");
int bridx = Integer.parseInt(bridx_s);
int result=ddao.deleteDataBoardReplyContent(bridx);
String msg = result>0? "[자료 삭제가 완료되었습니다.]":"[자료 삭제 실패]";

%>
<script>
window.alert('<%=msg%>');
location.href='dataBoard.jsp';
</script>