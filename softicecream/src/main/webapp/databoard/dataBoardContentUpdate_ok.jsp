<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.*"%>
<% %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="ddao" class="com.softicecream.databoard.DataBoardReplyDAO" />
<%
int size = 1024*1024*20;
String savePath = request.getRealPath("/databoard/data/");

MultipartRequest mr = new MultipartRequest(request, savePath, size, "utf-8", new DefaultFileRenamePolicy());
String content=mr.getParameter("content");
String fname=mr.getFilesystemName("fname");
String bridx_s=mr.getParameter("bridx");
int bridx = Integer.parseInt(bridx_s);
String msg = ddao.dataBoardUpdateContent(bridx, content, fname)>0? "수정완료":"수정실패";

%>
<script>
window.alert('<%=msg%>');
location.href='dataBoardContent.jsp';


</script>