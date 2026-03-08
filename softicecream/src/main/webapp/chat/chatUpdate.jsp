<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="chatdao" class="com.softicecream.chat.ChatDAO" scope="session"></jsp:useBean>
<%
String id=(String)session.getAttribute("id");
String cto=request.getParameter("cto");
chatdao.readYes(id, cto);
%>
<script>
location.href='<%=chatdao.getLink()%>'+'?click=write&cto='+'<%=cto%>';
</script>